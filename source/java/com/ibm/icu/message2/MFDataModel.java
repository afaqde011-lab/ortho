package com.ibm.icu.message2;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Deprecated
public class MFDataModel {

    @Deprecated
    public static class Attribute {
        public final String name;
        public final LiteralOrVariableRef value;

        @Deprecated
        public Attribute(String str, LiteralOrVariableRef literalOrVariableRef) {
            this.name = str;
            this.value = literalOrVariableRef;
        }
    }

    @Deprecated
    public static class CatchallKey implements LiteralOrCatchallKey {
        static final String AS_KEY_STRING = "<<::CatchallKey::>>";

        public static boolean isCatchAll(String str) {
            return AS_KEY_STRING.equals(str);
        }
    }

    @Deprecated
    public interface Declaration {
    }

    @Deprecated
    public interface Expression extends PatternPart {
    }

    @Deprecated
    public static class Function {
        public final String name;
        public final Map<String, Option> options;

        @Deprecated
        public Function(String str, Map<String, Option> map) {
            this.name = str;
            this.options = map;
        }
    }

    @Deprecated
    public static class FunctionExpression implements Expression {
        public final List<Attribute> attributes;
        public final Function function;

        @Deprecated
        public FunctionExpression(Function function, List<Attribute> list) {
            this.function = function;
            this.attributes = list;
        }
    }

    @Deprecated
    public static class InputDeclaration implements Declaration {
        public final String name;
        public final VariableExpression value;

        @Deprecated
        public InputDeclaration(String str, VariableExpression variableExpression) {
            this.name = str;
            this.value = variableExpression;
        }
    }

    @Deprecated
    public static class Literal implements LiteralOrVariableRef, LiteralOrCatchallKey {
        public final String value;

        @Deprecated
        public Literal(String str) {
            this.value = str;
        }
    }

    @Deprecated
    public static class LiteralExpression implements Expression {
        public final Literal arg;
        public final List<Attribute> attributes;
        public final Function function;

        @Deprecated
        public LiteralExpression(Literal literal, Function function, List<Attribute> list) {
            this.arg = literal;
            this.function = function;
            this.attributes = list;
        }
    }

    @Deprecated
    public interface LiteralOrCatchallKey {
    }

    @Deprecated
    public interface LiteralOrVariableRef {
    }

    @Deprecated
    public static class LocalDeclaration implements Declaration {
        public final String name;
        public final Expression value;

        @Deprecated
        public LocalDeclaration(String str, Expression expression) {
            this.name = str;
            this.value = expression;
        }
    }

    @Deprecated
    public static class Markup implements Expression {
        public final List<Attribute> attributes;
        public final Kind kind;
        public final String name;
        public final Map<String, Option> options;

        enum Kind {
            OPEN,
            CLOSE,
            STANDALONE
        }

        @Deprecated
        public Markup(Kind kind, String str, Map<String, Option> map, List<Attribute> list) {
            this.kind = kind;
            this.name = str;
            this.options = map;
            this.attributes = list;
        }
    }

    @Deprecated
    public interface Message {
    }

    @Deprecated
    public static class Option {
        public final String name;
        public final LiteralOrVariableRef value;

        @Deprecated
        public Option(String str, LiteralOrVariableRef literalOrVariableRef) {
            this.name = str;
            this.value = literalOrVariableRef;
        }
    }

    @Deprecated
    public static class Pattern {
        public final List<PatternPart> parts = new ArrayList();

        Pattern() {
        }
    }

    @Deprecated
    public static class PatternMessage implements Message {
        public final List<Declaration> declarations;
        public final Pattern pattern;

        @Deprecated
        public PatternMessage(List<Declaration> list, Pattern pattern) {
            this.declarations = list;
            this.pattern = pattern;
        }
    }

    @Deprecated
    public interface PatternPart {
    }

    @Deprecated
    public static class SelectMessage implements Message {
        public final List<Declaration> declarations;
        public final List<Expression> selectors;
        public final List<Variant> variants;

        @Deprecated
        public SelectMessage(List<Declaration> list, List<Expression> list2, List<Variant> list3) {
            this.declarations = list;
            this.selectors = list2;
            this.variants = list3;
        }
    }

    @Deprecated
    public static class StringPart implements PatternPart {
        public final String value;

        StringPart(String str) {
            this.value = str;
        }
    }

    @Deprecated
    public static class VariableExpression implements Expression {
        public final VariableRef arg;
        public final List<Attribute> attributes;
        public final Function function;

        @Deprecated
        public VariableExpression(VariableRef variableRef, Function function, List<Attribute> list) {
            this.arg = variableRef;
            this.function = function;
            this.attributes = list;
        }
    }

    @Deprecated
    public static class VariableRef implements LiteralOrVariableRef {
        public final String name;

        @Deprecated
        public VariableRef(String str) {
            this.name = str;
        }
    }

    @Deprecated
    public static class Variant implements LiteralOrCatchallKey {
        public final List<LiteralOrCatchallKey> keys;
        public final Pattern value;

        @Deprecated
        public Variant(List<LiteralOrCatchallKey> list, Pattern pattern) {
            this.keys = list;
            this.value = pattern;
        }
    }

    private MFDataModel() {
    }
}
