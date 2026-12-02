import { Fragment as _Fragment, jsx as _jsx, jsxs as _jsxs } from "react/jsx-runtime";
import { cx } from "./cx.js";

const ELEVATION_CLASSES = {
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
}) {
    const isInteractive = interactive || Boolean(onClick);
    const hasHeader = Boolean(title || subtitle || actions);
    const handleKeyDown = (event) => {
        if (!onClick) return;
        if (event.key === "Enter" || event.key === " ") {
            event.preventDefault();
            onClick(event);
        }
    };
    const cardClasses = cx(
        "card rounded-box border border-base-300 bg-base-100 text-base-content",
        ELEVATION_CLASSES[elevation],
        isInteractive &&
            "cursor-pointer transition hover:border-primary/50 hover:shadow-md focus-visible:outline-2 focus-visible:outline-primary focus-visible:outline-offset-2",
        className,
    );
    const content = _jsxs(_Fragment, {
        children: [
            hasHeader &&
                _jsxs("div", {
                    className: cx(
                        "flex flex-wrap items-start justify-between gap-2 border-base-300 border-b",
                        compact ? "px-4 py-3" : "px-5 py-3.5",
                    ),
                    children: [
                        _jsxs("div", {
                            className: "min-w-0 flex-1",
                            children: [
                                title &&
                                    _jsx("h2", {
                                        className: "m-0 font-semibold text-base leading-snug",
                                        children: title,
                                    }),
                                subtitle &&
                                    _jsx("p", { className: "mt-0.5 text-base-content/65 text-xs", children: subtitle }),
                            ],
                        }),
                        actions && _jsx("div", { className: "flex flex-wrap items-center gap-2", children: actions }),
                    ],
                }),
            children !== undefined &&
                children !== null &&
                _jsx("div", { className: cx("card-body gap-3", compact ? "p-4" : "p-5"), children: children }),
            footer &&
                _jsx("div", {
                    className: cx(
                        "flex flex-wrap items-center justify-end gap-2 border-base-300 border-t bg-base-200/40",
                        compact ? "px-4 py-2.5" : "px-5 py-3",
                    ),
                    children: footer,
                }),
        ],
    });
    if (isInteractive) {
        return _jsx("div", {
            role: "button",
            tabIndex: 0,
            onClick: onClick,
            onKeyDown: handleKeyDown,
            className: cardClasses,
            children: content,
        });
    }
    return _jsx("section", { className: cardClasses, children: content });
}
