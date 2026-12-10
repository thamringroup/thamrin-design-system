import { forwardRef, type InputHTMLAttributes, type ReactNode, useId } from "react";
import { cx } from "./cx.js";

export type ThamrinInputSize = "sm" | "md" | "lg";

export interface ThamrinInputProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "size" | "prefix"> {
    label?: ReactNode;
    hint?: ReactNode;
    error?: ReactNode;
    prefix?: ReactNode;
    suffix?: ReactNode;
    size?: ThamrinInputSize;
    wrapperClassName?: string;
    requiredIndicator?: boolean;
}

const INPUT_SIZE_CLASSES: Record<ThamrinInputSize, string> = {
    sm: "input-sm text-sm",
    md: "input-md text-sm",
    lg: "input-lg text-base",
};

export const ThamrinInput = forwardRef<HTMLInputElement, ThamrinInputProps>(function ThamrinInput(
    {
        id,
        label,
        hint,
        error,
        prefix,
        suffix,
        size = "md",
        disabled = false,
        readOnly = false,
        required = false,
        requiredIndicator,
        wrapperClassName,
        className,
        "aria-describedby": ariaDescribedBy,
        ...rest
    },
    ref,
) {
    const generatedId = useId();
    const inputId = id ?? generatedId;
    const hintId = hint ? `${inputId}-hint` : undefined;
    const errorId = error ? `${inputId}-error` : undefined;
    const describedBy = [ariaDescribedBy, errorId, hintId].filter(Boolean).join(" ") || undefined;
    const hasError = Boolean(error);
    const showRequired = requiredIndicator ?? required;

    return (
        <div className={cx("flex w-full flex-col gap-1.5", wrapperClassName)}>
            {label && (
                <label
                    htmlFor={inputId}
                    className={cx(
                        "flex items-center gap-1 font-medium text-sm",
                        disabled ? "text-[var(--color-disabled)]" : "text-base-content",
                    )}
                >
                    <span>{label}</span>
                    {showRequired && (
                        <span className="text-error" aria-hidden="true">
                            *
                        </span>
                    )}
                </label>
            )}
            <div
                className={cx(
                    "input input-bordered flex w-full items-center gap-2 rounded-field border-[1.5px]",
                    INPUT_SIZE_CLASSES[size],
                    // daisyUI defaults to a 20% base-content border; use the >= 5.5:1 field border token.
                    !hasError &&
                        "[--input-color:var(--color-field-border,var(--color-base-content))] focus-within:[--input-color:var(--color-base-content)]",
                    hasError && "input-error border-error",
                    disabled &&
                        "cursor-not-allowed border-base-300 bg-base-200 text-[var(--color-disabled)] opacity-100",
                    readOnly && !disabled && "bg-base-200/60",
                )}
            >
                {prefix && (
                    <span
                        className={cx(
                            "flex shrink-0 items-center",
                            disabled ? "text-[var(--color-disabled)]" : "text-base-content/65",
                        )}
                    >
                        {prefix}
                    </span>
                )}
                <input
                    ref={ref}
                    id={inputId}
                    disabled={disabled}
                    readOnly={readOnly}
                    required={required}
                    aria-invalid={hasError || undefined}
                    aria-describedby={describedBy}
                    className={cx(
                        "min-w-0 grow bg-transparent text-base-content outline-none placeholder:text-base-content/45 disabled:cursor-not-allowed disabled:text-[var(--color-disabled)]",
                        className,
                    )}
                    {...rest}
                />
                {suffix && (
                    <span
                        className={cx(
                            "flex shrink-0 items-center",
                            disabled ? "text-[var(--color-disabled)]" : "text-base-content/65",
                        )}
                    >
                        {suffix}
                    </span>
                )}
            </div>
            {error && (
                <p id={errorId} role="alert" className="text-error text-xs">
                    {error}
                </p>
            )}
            {hint && !error && (
                <p id={hintId} className="text-base-content/65 text-xs">
                    {hint}
                </p>
            )}
        </div>
    );
});
