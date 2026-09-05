import com.android.tools.smali.smali.Smali;
import com.android.tools.smali.smali.SmaliOptions;

public class Assemble {

    public static boolean run() throws Exception {
        var options = new SmaliOptions();
        options.outputDexFile = ".build/out.dex";
        return Smali.assemble(options, "src/");
    }
}
