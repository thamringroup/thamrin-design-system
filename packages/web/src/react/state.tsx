import type { ReactNode } from "react";
import { ThamrinButton } from "./button.js";
import { cx } from "./cx.js";

export interface ThamrinEmptyStateProps {
    icon?: ReactNode;
    title: ReactNode;
    description?: ReactNode;
    actionLabel?: string;
    onAction?: () => void;
    action?: ReactNode;
    secondaryAction?: ReactNode;
    className?: string;
}

export interface ThamrinErrorStateProps {
    icon?: ReactNode;
    title?: ReactNode;
    description?: ReactNode;
    retryLabel?: string;
    onRetry?: () => void;
    action?: ReactNode;
    className?: string;
}

function StateFrame({
    icon,
    title,
    description,
    actions,
    tone = "neutral",
    role,
    className,
}: {
    icon?: ReactNode;
    title: ReactNode;
    description?: ReactNode;
    actions?: ReactNode;
    tone?: "neutral" | "error";
    role?: "status" | "alert";
    className?: string;
}) {
    return (
        <div
            role={role}
            aria-live={role === "alert" ? "assertive" : undefined}
            className={cx(
                "card rounded-box border bg-base-100 text-base-content shadow-xs",
                tone === "error" ? "border-error/35" : "border-base-300",
                className,
            )}
        >
            <div className="card-body items-center px-6 py-10 text-center">
                {icon && (
                    <div
                        className={cx(
                            "mb-1 flex h-12 w-12 items-center justify-center rounded-full",
                            tone === "error" ? "bg-error/10 text-error" : "bg-base-200 text-base-content/65",
                        )}
                        aria-hidden="true"
                    >
                        {icon}
                    </div>
                )}
                <h3 className="m-0 font-semibold text-base">{title}</h3>
                {description && <p className="m-0 max-w-md text-base-content/70 text-sm">{description}</p>}
                {actions && <div className="mt-3 flex flex-wrap items-center justify-center gap-2">{actions}</div>}
            </div>
        </div>
    );
}

function DefaultEmptyIcon() {
    return (
        <svg viewBox="0 0 24 24" className="h-6 w-6 fill-none stroke-current" strokeWidth={1.75} aria-hidden="true">
            <path
                strokeLinecap="round"
                strokeLinejoin="round"
                d="M3 7.5A2.5 2.5 0 0 1 5.5 5h13A2.5 2.5 0 0 1 21 7.5v9a2.5 2.5 0 0 1-2.5 2.5h-13A2.5 2.5 0 0 1 3 16.5v-9Z"
            />
            <path strokeLinecap="round" strokeLinejoin="round" d="M3 13h4.5l1.5 2h6l1.5-2H21" />
        </svg>
    );
}

function DefaultErrorIcon() {
    return (
        <svg viewBox="0 0 24 24" className="h-6 w-6 fill-none stroke-current" strokeWidth={1.75} aria-hidden="true">
            <circle cx="12" cy="12" r="9" />
            <path strokeLinecap="round" d="M12 8v4.5" />
            <circle cx="12" cy="16" r="0.75" fill="currentColor" stroke="none" />
        </svg>
    );
}

export function ThamrinEmptyState({
    icon,
    title,
    description,
    actionLabel,
    onAction,
    action,
    secondaryAction,
    className,
}: ThamrinEmptyStateProps) {
    const primaryAction =
        action ??
        (actionLabel && onAction ? (
            <ThamrinButton size="sm" onClick={onAction}>
                {actionLabel}
            </ThamrinButton>
        ) : null);

    const actions =
        primaryAction || secondaryAction ? (
            <>
                {primaryAction}
                {secondaryAction}
            </>
        ) : null;

    return (
        <StateFrame
            icon={icon ?? <DefaultEmptyIcon />}
            title={title}
            description={description}
            actions={actions}
            tone="neutral"
            role="status"
            className={className}
        />
    );
}

export function ThamrinErrorState({
    icon,
    title = "Something went wrong",
    description,
    retryLabel = "Retry",
    onRetry,
    action,
    className,
}: ThamrinErrorStateProps) {
    const retryAction =
        action ??
        (onRetry ? (
            <ThamrinButton size="sm" variant="outline" onClick={onRetry}>
                {retryLabel}
            </ThamrinButton>
        ) : null);

    return (
        <StateFrame
            icon={icon ?? <DefaultErrorIcon />}
            title={title}
            description={description}
            actions={retryAction}
            tone="error"
            role="alert"
            className={className}
        />
    );
}
