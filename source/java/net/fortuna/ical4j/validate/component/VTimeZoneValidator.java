package net.fortuna.ical4j.validate.component;

import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.function.Consumer;
import net.fortuna.ical4j.model.ComponentList;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.component.Observance;
import net.fortuna.ical4j.model.component.VTimeZone;
import net.fortuna.ical4j.validate.ComponentValidator;
import net.fortuna.ical4j.validate.ValidationException;
import net.fortuna.ical4j.validate.ValidationRule;
import net.fortuna.ical4j.validate.Validator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class VTimeZoneValidator extends ComponentValidator<VTimeZone> {
    private final Validator itipValidator;

    public VTimeZoneValidator(List<ValidationRule> list) {
        super(list);
        this.itipValidator = new ComponentValidator(Arrays.asList(new ValidationRule(ValidationRule.ValidationType.One, Property.DTSTART, Property.TZOFFSETFROM, Property.TZOFFSETTO), new ValidationRule(ValidationRule.ValidationType.OneOrLess, Property.TZNAME)));
    }

    @Override // net.fortuna.ical4j.validate.ComponentValidator
    public void validate(VTimeZone vTimeZone) throws ValidationException {
        super.validate(vTimeZone);
        ComponentList<Observance> observances = vTimeZone.getObservances();
        final Validator validator = this.itipValidator;
        Objects.requireNonNull(validator);
        observances.forEach(new Consumer() { // from class: net.fortuna.ical4j.validate.component.VTimeZoneValidator$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                validator.validate((Observance) obj);
            }
        });
    }
}
