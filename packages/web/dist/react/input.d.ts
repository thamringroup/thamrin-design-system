import { type InputHTMLAttributes, type ReactNode } from "react";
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
export declare const ThamrinInput: import("react").ForwardRefExoticComponent<
    ThamrinInputProps & import("react").RefAttributes<HTMLInputElement>
>;
