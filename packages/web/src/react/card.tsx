import type { KeyboardEvent, MouseEventHandler, ReactNode } from "react";
import { cx } from "./cx.js";

export type ThamrinCardElevation = "none" | "sm" | "md" | "lg";

export interface ThamrinCardProps {
    title?: ReactNode;
    subtitle?: ReactNode;
    actions?: ReactNode;
    footer?: ReactNode;
    elevation?: ThamrinCardElevation;
    compact?: boolean;
    interactive?: boolean;
    onClick?: MouseEventHandler<HTMLElement>;
    children?: ReactNode;
    className?: string;
}

const ELEVATION_CLASSES: Record<ThamrinCardElevation, string> = {
    none: "shadow-none",
    sm: "shadow-sm",
    md: "shadow-md",
    lg: "shadow-lg",
};

export function ThamrinCard({
    title,
    subtitle,
    actions,
    footer,
    elevation = "sm",
    compact = false,
    interactive = false,
    onClick,
    children,
    className,
}: ThamrinCardProps) {
    const isInteractive = interactive || Boolean(onClick);
    const hasHeader = Boolean(title || subtitle || actions);

    const handleKeyDown = (event: KeyboardEvent<HTMLElement>) => {
        if (!onClick) return;
        if (event.key === "Enter" || event.key === " ") {
            event.preventDefault();
            onClick(event as unknown as Parameters<MouseEventHandler<HTMLElement>>[0]);
        }
    };

    const cardClasses = cx(
        "card rounded-box border border-base-300 bg-base-100 text-base-content",
        ELEVATION_CLASSES[elevation],
        isInteractive &&
            "cursor-pointer transition hover:border-primary/50 hover:shadow-md focus-visible:outline-2 focus-visible:outline-primary focus-visible:outline-offset-2",
        className,
    );

    const content = (
        <>
            {hasHeader && (
                <div
                    className={cx(
                        "flex flex-wrap items-start justify-between gap-2 border-base-300 border-b",
                        compact ? "px-4 py-3" : "px-5 py-3.5",
                    )}
                >
                    <div className="min-w-0 flex-1">
                        {title && <h2 className="m-0 font-semibold text-base leading-snug">{title}</h2>}
                        {subtitle && <p className="mt-0.5 text-base-content/65 text-xs">{subtitle}</p>}
                    </div>
                    {actions && <div className="flex flex-wrap items-center gap-2">{actions}</div>}
                </div>
            )}
            {children !== undefined && children !== null && (
                <div className={cx("card-body gap-3", compact ? "p-4" : "p-5")}>{children}</div>
            )}
            {footer && (
                <div
                    className={cx(
                        "flex flex-wrap items-center justify-end gap-2 border-base-300 border-t bg-base-200/40",
                        compact ? "px-4 py-2.5" : "px-5 py-3",
                    )}
                >
                    {footer}
                </div>
            )}
        </>
    );

    if (isInteractive) {
        return (
            // biome-ignore lint/a11y/useSemanticElements: card wraps block header/body content where native <button> is invalid HTML
            <div role="button" tabIndex={0} onClick={onClick} onKeyDown={handleKeyDown} className={cardClasses}>
                {content}
            </div>
        );
    }

    return <section className={cardClasses}>{content}</section>;
}
