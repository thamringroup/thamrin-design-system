import type { ReactNode } from "react";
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
export declare function ThamrinEmptyState({
    icon,
    title,
    description,
    actionLabel,
    onAction,
    action,
    secondaryAction,
    className,
}: ThamrinEmptyStateProps): import("react").JSX.Element;
export declare function ThamrinErrorState({
    icon,
    title,
    description,
    retryLabel,
    onRetry,
    action,
    className,
}: ThamrinErrorStateProps): import("react").JSX.Element;
