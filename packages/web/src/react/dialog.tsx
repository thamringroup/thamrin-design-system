import { type ReactNode, useEffect, useId } from "react";
import { ThamrinButton } from "./button.js";
import { cx } from "./cx.js";

export type ThamrinDialogSize = "sm" | "md" | "lg";

export interface ThamrinDialogProps {
    open: boolean;
    onClose?: () => void;
    title: ReactNode;
    description?: ReactNode;
    children?: ReactNode;
    footer?: ReactNode;
    size?: ThamrinDialogSize;
    closeOnBackdrop?: boolean;
    closeOnEscape?: boolean;
    showCloseButton?: boolean;
    className?: string;
}

export interface ThamrinConfirmDialogProps {
    open: boolean;
    title: ReactNode;
    description?: ReactNode;
    children?: ReactNode;
    confirmLabel?: string;
    cancelLabel?: string;
    destructive?: boolean;
    loading?: boolean;
    onConfirm: () => void;
    onCancel: () => void;
}

const SIZE_CLASSES: Record<ThamrinDialogSize, string> = {
    sm: "max-w-sm",
    md: "max-w-lg",
    lg: "max-w-2xl",
};

export function ThamrinDialog({
    open,
    onClose,
    title,
    description,
    children,
    footer,
    size = "md",
    closeOnBackdrop = true,
    closeOnEscape = true,
    showCloseButton = true,
    className,
}: ThamrinDialogProps) {
    const titleId = useId();
    const descriptionId = useId();

    useEffect(() => {
        if (!open || !closeOnEscape || !onClose) return;
        const handleKeyDown = (event: KeyboardEvent) => {
            if (event.key === "Escape") {
                onClose();
            }
        };
        window.addEventListener("keydown", handleKeyDown);
        return () => window.removeEventListener("keydown", handleKeyDown);
    }, [open, closeOnEscape, onClose]);

    if (!open) {
        return null;
    }

    return (
        <div
            className="modal modal-open"
            role="dialog"
            aria-modal="true"
            aria-labelledby={titleId}
            aria-describedby={description ? descriptionId : undefined}
        >
            <div
                className={cx(
                    "modal-box flex max-h-[85vh] w-full flex-col gap-4 rounded-box border border-base-300 bg-base-100 p-0 text-base-content shadow-lg",
                    SIZE_CLASSES[size],
                    className,
                )}
            >
                <div className="flex items-start justify-between gap-3 border-base-300 border-b px-5 py-4">
                    <div className="min-w-0 flex-1">
                        <h2 id={titleId} className="m-0 font-semibold text-lg leading-snug">
                            {title}
                        </h2>
                        {description && (
                            <p id={descriptionId} className="mt-1 text-base-content/70 text-sm">
                                {description}
                            </p>
                        )}
                    </div>
                    {showCloseButton && onClose && (
                        <button
                            type="button"
                            onClick={onClose}
                            aria-label="Close dialog"
                            className="btn btn-ghost btn-sm btn-circle shrink-0"
                        >
                            ✕
                        </button>
                    )}
                </div>

                {children !== undefined && children !== null && (
                    <div className="min-h-0 flex-1 overflow-y-auto px-5 py-1 text-sm">{children}</div>
                )}

                {footer && (
                    <div className="modal-action m-0 flex flex-wrap justify-end gap-2 border-base-300 border-t bg-base-200/40 px-5 py-3">
                        {footer}
                    </div>
                )}
            </div>
            {closeOnBackdrop && onClose && (
                <button
                    type="button"
                    aria-label="Close modal backdrop"
                    className="modal-backdrop cursor-default border-0 bg-neutral/50"
                    onClick={onClose}
                />
            )}
        </div>
    );
}

export function ThamrinConfirmDialog({
    open,
    title,
    description,
    children,
    confirmLabel = "Confirm",
    cancelLabel = "Cancel",
    destructive = false,
    loading = false,
    onConfirm,
    onCancel,
}: ThamrinConfirmDialogProps) {
    return (
        <ThamrinDialog
            open={open}
            onClose={loading ? undefined : onCancel}
            title={title}
            description={description}
            size="sm"
            closeOnBackdrop={!loading}
            closeOnEscape={!loading}
            showCloseButton={!loading}
            footer={
                <>
                    <ThamrinButton variant="ghost" size="sm" disabled={loading} onClick={onCancel}>
                        {cancelLabel}
                    </ThamrinButton>
                    <ThamrinButton
                        variant={destructive ? "destructive" : "primary"}
                        size="sm"
                        loading={loading}
                        onClick={onConfirm}
                    >
                        {confirmLabel}
                    </ThamrinButton>
                </>
            }
        >
            {children}
        </ThamrinDialog>
    );
}
