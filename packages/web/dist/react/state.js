import { Fragment as _Fragment, jsx as _jsx, jsxs as _jsxs } from "react/jsx-runtime";
import { ThamrinButton } from "./button.js";
import { cx } from "./cx.js";

function StateFrame({ icon, title, description, actions, tone = "neutral", role, className }) {
    return _jsx("div", {
        role: role,
        "aria-live": role === "alert" ? "assertive" : undefined,
        className: cx(
            "card rounded-box border bg-base-100 text-base-content shadow-xs",
            tone === "error" ? "border-error/35" : "border-base-300",
            className,
        ),
        children: _jsxs("div", {
            className: "card-body items-center px-6 py-10 text-center",
            children: [
                icon &&
                    _jsx("div", {
                        className: cx(
                            "mb-1 flex h-12 w-12 items-center justify-center rounded-full",
                            tone === "error" ? "bg-error/10 text-error" : "bg-base-200 text-base-content/65",
                        ),
                        "aria-hidden": "true",
                        children: icon,
                    }),
                _jsx("h3", { className: "m-0 font-semibold text-base", children: title }),
                description &&
                    _jsx("p", { className: "m-0 max-w-md text-base-content/70 text-sm", children: description }),
                actions &&
                    _jsx("div", {
                        className: "mt-3 flex flex-wrap items-center justify-center gap-2",
                        children: actions,
                    }),
            ],
        }),
    });
}
function DefaultEmptyIcon() {
    return _jsxs("svg", {
        viewBox: "0 0 24 24",
        className: "h-6 w-6 fill-none stroke-current",
        strokeWidth: 1.75,
        "aria-hidden": "true",
        children: [
            _jsx("path", {
                strokeLinecap: "round",
                strokeLinejoin: "round",
                d: "M3 7.5A2.5 2.5 0 0 1 5.5 5h13A2.5 2.5 0 0 1 21 7.5v9a2.5 2.5 0 0 1-2.5 2.5h-13A2.5 2.5 0 0 1 3 16.5v-9Z",
            }),
            _jsx("path", { strokeLinecap: "round", strokeLinejoin: "round", d: "M3 13h4.5l1.5 2h6l1.5-2H21" }),
        ],
    });
}
function DefaultErrorIcon() {
    return _jsxs("svg", {
        viewBox: "0 0 24 24",
        className: "h-6 w-6 fill-none stroke-current",
        strokeWidth: 1.75,
        "aria-hidden": "true",
        children: [
            _jsx("circle", { cx: "12", cy: "12", r: "9" }),
            _jsx("path", { strokeLinecap: "round", d: "M12 8v4.5" }),
            _jsx("circle", { cx: "12", cy: "16", r: "0.75", fill: "currentColor", stroke: "none" }),
        ],
    });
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
}) {
    const primaryAction =
        action ??
        (actionLabel && onAction
            ? _jsx(ThamrinButton, { size: "sm", onClick: onAction, children: actionLabel })
            : null);
    const actions =
        primaryAction || secondaryAction ? _jsxs(_Fragment, { children: [primaryAction, secondaryAction] }) : null;
    return _jsx(StateFrame, {
        icon: icon ?? _jsx(DefaultEmptyIcon, {}),
        title: title,
        description: description,
        actions: actions,
        tone: "neutral",
        role: "status",
        className: className,
    });
}
export function ThamrinErrorState({
    icon,
    title = "Something went wrong",
    description,
    retryLabel = "Retry",
    onRetry,
    action,
    className,
}) {
    const retryAction =
        action ??
        (onRetry
            ? _jsx(ThamrinButton, { size: "sm", variant: "outline", onClick: onRetry, children: retryLabel })
            : null);
    return _jsx(StateFrame, {
        icon: icon ?? _jsx(DefaultErrorIcon, {}),
        title: title,
        description: description,
        actions: retryAction,
        tone: "error",
        role: "alert",
        className: className,
    });
}
