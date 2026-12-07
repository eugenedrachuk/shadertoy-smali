import com.android.tools.smali.smali.Smali;
import com.android.tools.smali.smali.SmaliOptions;
import com.reandroid.apk.AndroidFrameworks;
import com.reandroid.apk.ApkModule;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.xml.XMLFactory;
import java.io.File;
import java.net.URI;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Collections;
import org.xmlpull.v1.XmlPullParser;

public class Assemble {

    public static boolean run() throws Exception {
        {
            log("Compiling '" + MANIFEST_FILE + "'... ");

            var apkModule = new ApkModule();
            apkModule.setTableBlock(new TableBlock());

            var manifest = new AndroidManifestBlock();
            apkModule.setManifest(manifest);
            apkModule.initializeAndroidFramework(AndroidFrameworks.getLatest().getVersionCode());

            XmlPullParser parser = XMLFactory.newPullParser(new File(MANIFEST_FILE));
            manifest.parse(parser);

            apkModule.writeApk(new File(OUTPUT_APK));

            log("Done\n");
        }
        {
            log("Assembling '" + OUTPUT_DEX + "'... ");
            var options = new SmaliOptions();
            options.outputDexFile = OUTPUT_DEX;
            if (!Smali.assemble(options, SRC_DIR + "smali/")) {
                return false;
            }
            log("Done\n");
        }
        {
            log("Copying '" + OUTPUT_DEX + "' to '" + OUTPUT_APK + "'... ");
            try (FileSystem fs = FileSystems.newFileSystem(Paths.get(OUTPUT_APK), (ClassLoader)null)) {
                // copy classes.dex
                Path fileToAdd    = Paths.get(OUTPUT_DEX);
                Path internalPath = fs.getPath("/" + CLASSES_DEX);
                Files.copy(fileToAdd, internalPath, StandardCopyOption.REPLACE_EXISTING);

                // copy libshadertoy.so
                Files.createDirectories(fs.getPath(NATIVE_ARM64_PATH));
                fileToAdd    = Paths.get(EXTERNAL_DIR + LIBSHADERTOY);
                internalPath = fs.getPath(NATIVE_ARM64_PATH + LIBSHADERTOY);
                Files.copy(fileToAdd, internalPath, StandardCopyOption.REPLACE_EXISTING);
            }
            log("Done\n");
        }
        {
            int ret;
            Path keystorePath = Paths.get(KEYSTORE_FILE);
            if (!Files.exists(keystorePath)) {
                log("Keystore doesn't exist. Creating '" + KEYSTORE_FILE + "'... ");
                ret = new ProcessBuilder(
                    "keytool",
                    "-genkeypair",
                    "-alias", KEY_ALIAS,
                    "-keystore", KEYSTORE_FILE,
                    "-storepass", PASSWORD,
                    "-keypass", PASSWORD,
                    "-keyalg", "RSA",
                    "-dname", "CN=",
                    "-validity", "36500"
                ).start().waitFor();
                if (ret != 0) {
                    log("Cannot create keystore :(\n");
                    return false;
                }
                if (!Files.exists(keystorePath)) throw new IllegalStateException();
                log("Done\n");
            }
            log("Signing '" + OUTPUT_APK + "'... ");
            ret = new ProcessBuilder(
                "jarsigner", OUTPUT_APK,
                "-keystore", KEYSTORE_FILE, KEY_ALIAS,
                "-storepass", PASSWORD,
                "-keypass", PASSWORD
            ).start().waitFor();
                if (ret != 0) {
                    log("Cannot sign the apk :(\n");
                    return false;
                }
            log("Done\n");
        }

        // Copy
        Files.copy(Paths.get(OUTPUT_APK), Paths.get(APK_NAME), StandardCopyOption.REPLACE_EXISTING);
        log(APK_NAME + " is ready to be installed.\n");

        return true;
    }

    static void log(String msg) {
        System.out.print(msg);
    }

    private static String BUILD_DIR = ".build/";
    private static String EXTERNAL_DIR = "external/";
    private static String SRC_DIR = "src/";

    private static String NATIVE_ARM64_PATH = "/lib/arm64-v8a/";

    private static String MANIFEST_FILE = SRC_DIR + "AndroidManifest.xml";

    private static String CLASSES_DEX  = "classes.dex";
    private static String LIBSHADERTOY = "libshadertoy.so";
    private static String APK_NAME     = "ShaderToy.apk";

    private static String OUTPUT_APK =    BUILD_DIR + APK_NAME;
    private static String OUTPUT_DEX =    BUILD_DIR + CLASSES_DEX;
    private static String KEYSTORE_FILE = BUILD_DIR + "keystore.jks";

    private static String KEY_ALIAS = "debug";
    private static String PASSWORD = "111111";
}
