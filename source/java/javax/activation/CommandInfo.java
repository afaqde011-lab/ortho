package javax.activation;

import java.beans.Beans;
import java.io.Externalizable;
import java.io.IOException;
import java.io.InputStream;
import java.io.ObjectInputStream;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CommandInfo {
    private String className;
    private String verb;

    public CommandInfo(String str, String str2) {
        this.verb = str;
        this.className = str2;
    }

    public String getCommandClass() {
        return this.className;
    }

    public String getCommandName() {
        return this.verb;
    }

    public Object getCommandObject(DataHandler dataHandler, ClassLoader classLoader) throws IOException, ClassNotFoundException {
        InputStream inputStream;
        Object objInstantiate = Beans.instantiate(classLoader, this.className);
        if (objInstantiate != null) {
            if (objInstantiate instanceof CommandObject) {
                ((CommandObject) objInstantiate).setCommandContext(this.verb, dataHandler);
                return objInstantiate;
            }
            if ((objInstantiate instanceof Externalizable) && dataHandler != null && (inputStream = dataHandler.getInputStream()) != null) {
                ((Externalizable) objInstantiate).readExternal(new ObjectInputStream(inputStream));
            }
        }
        return objInstantiate;
    }
}
