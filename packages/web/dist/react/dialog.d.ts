import { type ReactNode } from "react";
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
export declare function ThamrinDialog({
    open,
    onClose,
    title,
    description,
    children,
    footer,
    size,
    closeOnBackdrop,
    closeOnEscape,
    showCloseButton,
    className,
}: ThamrinDialogProps): import("react").JSX.Element | null;
export declare function ThamrinConfirmDialog({
    open,
    title,
    description,
    children,
    confirmLabel,
    cancelLabel,
    destructive,
    loading,
    onConfirm,
    onCancel,
}: ThamrinConfirmDialogProps): import("react").JSX.Element;
