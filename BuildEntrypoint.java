import java.io.File;
import java.net.URI;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import javax.tools.ToolProvider;

public class BuildEntrypoint {

    public static void main(String[] cmdLineArgs) throws Exception {
        new File(BUILDSCRIPT_BUILD_DIR).mkdirs();

        var smaliClassPath = new ArrayList<String>(); {
            for (var smaliJar : new File(EXTERNAL_SMALI).listFiles()) {
                smaliClassPath.add(smaliJar.getPath());
            }
        }

        var args = new ArrayList<String>();
        add(args, "-d", BUILDSCRIPT_BUILD_DIR);
        add(args, BUILDSCRIPT_SRC_DIR + ASSEMBLE_CLASS + ".java");
        {
            var classpath = new ArrayList<String>(smaliClassPath);
            classpath.add(BUILDSCRIPT_SRC_DIR);
            add(args, "-cp", String.join(File.pathSeparator, classpath));
        }

        ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(new String[0]));

        URLClassLoader classLoader; {
            var urls = new ArrayList<URL>();
            for (var path : smaliClassPath) {
                urls.add(URI.create("file:" + path).toURL());
            }
            urls.add(URI.create("file:" + BUILDSCRIPT_BUILD_DIR).toURL());
            classLoader = new URLClassLoader(urls.toArray(new URL[0]));
        }
        var assembleClass = Class.forName(ASSEMBLE_CLASS, true, classLoader);
        if (!(Boolean)assembleClass.getMethod("run").invoke(null)) {
            System.exit(1);
        }
    }

    @SafeVarargs
    private static <T> void add(List<T> target, T... values) {
        for (var v : values) target.add(v);
    }

    private static String EXTERNAL_SMALI = "external/smali/";
    private static String BUILDSCRIPT_SRC_DIR = "buildscript/";
    private static String BUILDSCRIPT_BUILD_DIR = ".build/buildscript/";
    private static String ASSEMBLE_CLASS = "Assemble";
}
