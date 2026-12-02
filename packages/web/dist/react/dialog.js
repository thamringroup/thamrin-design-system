import { useEffect, useId } from "react";
import { Fragment as _Fragment, jsx as _jsx, jsxs as _jsxs } from "react/jsx-runtime";
import { ThamrinButton } from "./button.js";
import { cx } from "./cx.js";

const SIZE_CLASSES = {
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
}) {
    const titleId = useId();
    const descriptionId = useId();
    useEffect(() => {
        if (!open || !closeOnEscape || !onClose) return;
        const handleKeyDown = (event) => {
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
    return _jsxs("div", {
        className: "modal modal-open",
        role: "dialog",
        "aria-modal": "true",
        "aria-labelledby": titleId,
        "aria-describedby": description ? descriptionId : undefined,
        children: [
            _jsxs("div", {
                className: cx(
                    "modal-box flex max-h-[85vh] w-full flex-col gap-4 rounded-box border border-base-300 bg-base-100 p-0 text-base-content shadow-lg",
                    SIZE_CLASSES[size],
                    className,
                ),
                children: [
                    _jsxs("div", {
                        className: "flex items-start justify-between gap-3 border-base-300 border-b px-5 py-4",
                        children: [
                            _jsxs("div", {
                                className: "min-w-0 flex-1",
                                children: [
                                    _jsx("h2", {
                                        id: titleId,
                                        className: "m-0 font-semibold text-lg leading-snug",
                                        children: title,
                                    }),
                                    description &&
                                        _jsx("p", {
                                            id: descriptionId,
                                            className: "mt-1 text-base-content/70 text-sm",
                                            children: description,
                                        }),
                                ],
                            }),
                            showCloseButton &&
                                onClose &&
                                _jsx("button", {
                                    type: "button",
                                    onClick: onClose,
                                    "aria-label": "Close dialog",
                                    className: "btn btn-ghost btn-sm btn-circle shrink-0",
                                    children: "\u2715",
                                }),
                        ],
                    }),
                    children !== undefined &&
                        children !== null &&
                        _jsx("div", {
                            className: "min-h-0 flex-1 overflow-y-auto px-5 py-1 text-sm",
                            children: children,
                        }),
                    footer &&
                        _jsx("div", {
                            className:
                                "modal-action m-0 flex flex-wrap justify-end gap-2 border-base-300 border-t bg-base-200/40 px-5 py-3",
                            children: footer,
                        }),
                ],
            }),
            closeOnBackdrop &&
                onClose &&
                _jsx("button", {
                    type: "button",
                    "aria-label": "Close modal backdrop",
                    className: "modal-backdrop cursor-default border-0 bg-neutral/50",
                    onClick: onClose,
                }),
        ],
    });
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
}) {
    return _jsx(ThamrinDialog, {
        open: open,
        onClose: loading ? undefined : onCancel,
        title: title,
        description: description,
        size: "sm",
        closeOnBackdrop: !loading,
        closeOnEscape: !loading,
        showCloseButton: !loading,
        footer: _jsxs(_Fragment, {
            children: [
                _jsx(ThamrinButton, {
                    variant: "ghost",
                    size: "sm",
                    disabled: loading,
                    onClick: onCancel,
                    children: cancelLabel,
                }),
                _jsx(ThamrinButton, {
                    variant: destructive ? "destructive" : "primary",
                    size: "sm",
                    loading: loading,
                    onClick: onConfirm,
                    children: confirmLabel,
                }),
            ],
        }),
        children: children,
    });
}
