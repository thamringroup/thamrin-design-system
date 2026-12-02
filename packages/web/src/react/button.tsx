import { type ButtonHTMLAttributes, forwardRef, type ReactNode } from "react";
import { cx } from "./cx.js";

export type ThamrinButtonVariant = "primary" | "secondary" | "outline" | "ghost" | "error" | "destructive";
export type ThamrinButtonSize = "sm" | "md" | "lg";

export interface ThamrinButtonProps extends Omit<ButtonHTMLAttributes<HTMLButtonElement>, "color"> {
    variant?: ThamrinButtonVariant;
    size?: ThamrinButtonSize;
    loading?: boolean;
    fullWidth?: boolean;
    leftIcon?: ReactNode;
    rightIcon?: ReactNode;
}

const VARIANT_CLASSES: Record<ThamrinButtonVariant, string> = {
    primary:
        "btn-primary disabled:border-[var(--color-disabled)] disabled:bg-[var(--color-disabled)] disabled:text-base-100",
    secondary:
        "btn-secondary disabled:border-[var(--color-disabled)] disabled:bg-[var(--color-disabled)] disabled:text-base-100",
    outline:
        "btn-outline disabled:border-[var(--color-disabled)] disabled:bg-transparent disabled:text-[var(--color-disabled)]",
    ghost: "btn-ghost disabled:bg-transparent disabled:text-[var(--color-disabled)]",
    error: "btn-error disabled:border-[var(--color-disabled)] disabled:bg-[var(--color-disabled)] disabled:text-base-100",
    destructive:
        "btn-error disabled:border-[var(--color-disabled)] disabled:bg-[var(--color-disabled)] disabled:text-base-100",
};

const SIZE_CLASSES: Record<ThamrinButtonSize, string> = {
    sm: "btn-sm",
    md: "btn-md",
    lg: "btn-lg",
};

export const ThamrinButton = forwardRef<HTMLButtonElement, ThamrinButtonProps>(function ThamrinButton(
    {
        variant = "primary",
        size = "md",
        loading = false,
        fullWidth = false,
        leftIcon,
        rightIcon,
        disabled = false,
        type = "button",
        className,
        children,
        ...rest
    },
    ref,
) {
    const isDisabled = disabled || loading;

    return (
        <button
            ref={ref}
            type={type}
            disabled={isDisabled}
            aria-busy={loading || undefined}
            aria-disabled={isDisabled || undefined}
            className={cx(
                "btn rounded-selector font-medium disabled:cursor-not-allowed disabled:opacity-100",
                VARIANT_CLASSES[variant],
                SIZE_CLASSES[size],
                fullWidth && "btn-block w-full",
                className,
            )}
            {...rest}
        >
            {loading ? <span className="loading loading-spinner loading-xs" aria-hidden="true" /> : leftIcon}
            {children}
            {!loading && rightIcon}
        </button>
    );
});
