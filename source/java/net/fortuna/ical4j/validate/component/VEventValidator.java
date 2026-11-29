package net.fortuna.ical4j.validate.component;

import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import net.fortuna.ical4j.model.Component;
import net.fortuna.ical4j.model.ComponentList;
import net.fortuna.ical4j.model.Property;
import net.fortuna.ical4j.model.component.VAlarm;
import net.fortuna.ical4j.model.component.VEvent;
import net.fortuna.ical4j.validate.ComponentValidator;
import net.fortuna.ical4j.validate.ValidationException;
import net.fortuna.ical4j.validate.ValidationRule;
import net.fortuna.ical4j.validate.Validator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public class VEventValidator extends ComponentValidator<VEvent> {
    private final boolean alarmsAllowed;
    private final Validator<VAlarm> itipValidator;

    public VEventValidator(List<ValidationRule> list) {
        this(list, true);
    }

    public VEventValidator(List<ValidationRule> list, boolean z) {
        super(list);
        this.itipValidator = new ComponentValidator(Arrays.asList(new ValidationRule(ValidationRule.ValidationType.One, Property.ACTION, Property.TRIGGER), new ValidationRule(ValidationRule.ValidationType.OneOrLess, Property.DESCRIPTION, Property.DURATION, Property.REPEAT, Property.SUMMARY)));
        this.alarmsAllowed = z;
    }

    @Override // net.fortuna.ical4j.validate.ComponentValidator
    public void validate(VEvent vEvent) throws ValidationException {
        super.validate(vEvent);
        if (!this.alarmsAllowed) {
            ComponentValidator.assertNone(Component.VALARM, vEvent.getAlarms());
            return;
        }
        ComponentList<VAlarm> alarms = vEvent.getAlarms();
        Validator<VAlarm> validator = this.itipValidator;
        Objects.requireNonNull(validator);
        alarms.forEach(new VEventValidator$$ExternalSyntheticLambda1(validator));
    }
}
