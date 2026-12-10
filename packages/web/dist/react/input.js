import { forwardRef, useId } from "react";
import { jsx as _jsx, jsxs as _jsxs } from "react/jsx-runtime";
import { cx } from "./cx.js";

const INPUT_SIZE_CLASSES = {
    sm: "input-sm text-sm",
    md: "input-md text-sm",
    lg: "input-lg text-base",
};
export const ThamrinInput = forwardRef(function ThamrinInput(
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
    return _jsxs("div", {
        className: cx("flex w-full flex-col gap-1.5", wrapperClassName),
        children: [
            label &&
                _jsxs("label", {
                    htmlFor: inputId,
                    className: cx(
                        "flex items-center gap-1 font-medium text-sm",
                        disabled ? "text-[var(--color-disabled)]" : "text-base-content",
                    ),
                    children: [
                        _jsx("span", { children: label }),
                        showRequired && _jsx("span", { className: "text-error", "aria-hidden": "true", children: "*" }),
                    ],
                }),
            _jsxs("div", {
                className: cx(
                    "input input-bordered flex w-full items-center gap-2 rounded-field border-[1.5px]",
                    INPUT_SIZE_CLASSES[size],
                    // daisyUI defaults to a 20% base-content border; use the >= 5.5:1 field border token.
                    !hasError &&
                        "[--input-color:var(--color-field-border,var(--color-base-content))] focus-within:[--input-color:var(--color-base-content)]",
                    hasError && "input-error border-error",
                    disabled &&
                        "cursor-not-allowed border-base-300 bg-base-200 text-[var(--color-disabled)] opacity-100",
                    readOnly && !disabled && "bg-base-200/60",
                ),
                children: [
                    prefix &&
                        _jsx("span", {
                            className: cx(
                                "flex shrink-0 items-center",
                                disabled ? "text-[var(--color-disabled)]" : "text-base-content/65",
                            ),
                            children: prefix,
                        }),
                    _jsx("input", {
                        ref: ref,
                        id: inputId,
                        disabled: disabled,
                        readOnly: readOnly,
                        required: required,
                        "aria-invalid": hasError || undefined,
                        "aria-describedby": describedBy,
                        className: cx(
                            "min-w-0 grow bg-transparent text-base-content outline-none placeholder:text-base-content/45 disabled:cursor-not-allowed disabled:text-[var(--color-disabled)]",
                            className,
                        ),
                        ...rest,
                    }),
                    suffix &&
                        _jsx("span", {
                            className: cx(
                                "flex shrink-0 items-center",
                                disabled ? "text-[var(--color-disabled)]" : "text-base-content/65",
                            ),
                            children: suffix,
                        }),
                ],
            }),
            error && _jsx("p", { id: errorId, role: "alert", className: "text-error text-xs", children: error }),
            hint && !error && _jsx("p", { id: hintId, className: "text-base-content/65 text-xs", children: hint }),
        ],
    });
});
