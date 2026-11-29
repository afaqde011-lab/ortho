package io.reactivex.rxjava3.exceptions;

import java.io.PrintStream;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.LinkedHashSet;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final class CompositeException extends RuntimeException {
    private static final long serialVersionUID = 3026362227162912146L;
    private Throwable cause;

    /* JADX INFO: renamed from: exceptions, reason: collision with root package name */
    private final List<Throwable> f13exceptions;
    private final String message;

    static final class ExceptionOverview extends RuntimeException {
        private static final long serialVersionUID = 3875212506787802066L;

        ExceptionOverview(String str) {
            super(str);
        }

        @Override // java.lang.Throwable
        public synchronized Throwable fillInStackTrace() {
            return this;
        }
    }

    static abstract class PrintStreamOrWriter {
        PrintStreamOrWriter() {
        }

        abstract void println(Object obj);
    }

    static final class WrappedPrintStream extends PrintStreamOrWriter {
        private final PrintStream printStream;

        WrappedPrintStream(PrintStream printStream) {
            this.printStream = printStream;
        }

        @Override // io.reactivex.rxjava3.exceptions.CompositeException.PrintStreamOrWriter
        void println(Object obj) {
            this.printStream.println(obj);
        }
    }

    static final class WrappedPrintWriter extends PrintStreamOrWriter {
        private final PrintWriter printWriter;

        WrappedPrintWriter(PrintWriter printWriter) {
            this.printWriter = printWriter;
        }

        @Override // io.reactivex.rxjava3.exceptions.CompositeException.PrintStreamOrWriter
        void println(Object obj) {
            this.printWriter.println(obj);
        }
    }

    public CompositeException(Iterable<? extends Throwable> iterable) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (iterable != null) {
            for (Throwable th : iterable) {
                if (th instanceof CompositeException) {
                    linkedHashSet.addAll(((CompositeException) th).getExceptions());
                } else if (th != null) {
                    linkedHashSet.add(th);
                } else {
                    linkedHashSet.add(new NullPointerException("Throwable was null!"));
                }
            }
        } else {
            linkedHashSet.add(new NullPointerException("errors was null"));
        }
        if (linkedHashSet.isEmpty()) {
            throw new IllegalArgumentException("errors is empty");
        }
        List<Throwable> listUnmodifiableList = Collections.unmodifiableList(new ArrayList(linkedHashSet));
        this.f13exceptions = listUnmodifiableList;
        this.message = listUnmodifiableList.size() + " exceptions occurred. ";
    }

    public CompositeException(Throwable... thArr) {
        this(thArr == null ? Collections.singletonList(new NullPointerException("exceptions was null")) : Arrays.asList(thArr));
    }

    private void appendStackTrace(StringBuilder sb, Throwable th, String str) {
        sb.append(str);
        sb.append(th);
        sb.append('\n');
        for (StackTraceElement stackTraceElement : th.getStackTrace()) {
            sb.append("\t\tat ");
            sb.append(stackTraceElement);
            sb.append('\n');
        }
        if (th.getCause() != null) {
            sb.append("\tCaused by: ");
            appendStackTrace(sb, th.getCause(), "");
        }
    }

    private void printStackTrace(PrintStreamOrWriter printStreamOrWriter) {
        StringBuilder sb = new StringBuilder(128);
        sb.append(this);
        sb.append('\n');
        for (StackTraceElement stackTraceElement : getStackTrace()) {
            sb.append("\tat ");
            sb.append(stackTraceElement);
            sb.append('\n');
        }
        int i = 1;
        for (Throwable th : this.f13exceptions) {
            sb.append("  ComposedException ");
            sb.append(i);
            sb.append(" :\n");
            appendStackTrace(sb, th, "\t");
            i++;
        }
        printStreamOrWriter.println(sb.toString());
    }

    @Override // java.lang.Throwable
    public synchronized Throwable getCause() {
        int i;
        if (this.cause == null) {
            String property = System.getProperty("line.separator");
            if (this.f13exceptions.size() > 1) {
                IdentityHashMap identityHashMap = new IdentityHashMap();
                StringBuilder sb = new StringBuilder();
                sb.append("Multiple exceptions (");
                sb.append(this.f13exceptions.size());
                sb.append(")");
                sb.append(property);
                for (Throwable cause : this.f13exceptions) {
                    int i2 = 0;
                    while (cause != null) {
                        for (int i3 = 0; i3 < i2; i3++) {
                            sb.append("  ");
                        }
                        sb.append("|-- ");
                        sb.append(cause.getClass().getCanonicalName());
                        sb.append(": ");
                        String message = cause.getMessage();
                        if (message == null || !message.contains(property)) {
                            sb.append(message);
                            sb.append(property);
                        } else {
                            sb.append(property);
                            for (String str : message.split(property)) {
                                for (int i4 = 0; i4 < i2 + 2; i4++) {
                                    sb.append("  ");
                                }
                                sb.append(str);
                                sb.append(property);
                            }
                        }
                        int i5 = 0;
                        while (true) {
                            i = i2 + 2;
                            if (i5 >= i) {
                                break;
                            }
                            sb.append("  ");
                            i5++;
                        }
                        StackTraceElement[] stackTrace = cause.getStackTrace();
                        if (stackTrace.length > 0) {
                            sb.append("at ");
                            sb.append(stackTrace[0]);
                            sb.append(property);
                        }
                        if (identityHashMap.containsKey(cause)) {
                            Throwable cause2 = cause.getCause();
                            if (cause2 == null) {
                                break;
                            }
                            for (int i6 = 0; i6 < i; i6++) {
                                sb.append("  ");
                            }
                            sb.append("|-- ");
                            sb.append("(cause not expanded again) ");
                            sb.append(cause2.getClass().getCanonicalName());
                            sb.append(": ");
                            sb.append(cause2.getMessage());
                            sb.append(property);
                            break;
                        }
                        identityHashMap.put(cause, true);
                        cause = cause.getCause();
                        i2++;
                    }
                }
                this.cause = new ExceptionOverview(sb.toString().trim());
            } else {
                this.cause = this.f13exceptions.get(0);
            }
        }
        return this.cause;
    }

    public List<Throwable> getExceptions() {
        return this.f13exceptions;
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        return this.message;
    }

    @Override // java.lang.Throwable
    public void printStackTrace() {
        printStackTrace(System.err);
    }

    @Override // java.lang.Throwable
    public void printStackTrace(PrintStream printStream) {
        printStackTrace(new WrappedPrintStream(printStream));
    }

    @Override // java.lang.Throwable
    public void printStackTrace(PrintWriter printWriter) {
        printStackTrace(new WrappedPrintWriter(printWriter));
    }

    public int size() {
        return this.f13exceptions.size();
    }
}
