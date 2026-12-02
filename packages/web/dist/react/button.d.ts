import { type ButtonHTMLAttributes, type ReactNode } from "react";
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
export declare const ThamrinButton: import("react").ForwardRefExoticComponent<
    ThamrinButtonProps & import("react").RefAttributes<HTMLButtonElement>
>;
