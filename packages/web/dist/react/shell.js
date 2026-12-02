import { useId, useState } from "react";
import { Fragment as _Fragment, jsx as _jsx, jsxs as _jsxs } from "react/jsx-runtime";
import { cx } from "./cx.js";
export function ThamrinPageHeader({ title, subtitle, breadcrumbs, leading, actions, className }) {
    return _jsxs("header", {
        className: cx("flex flex-col gap-2 border-base-300 border-b pb-4", className),
        children: [
            breadcrumbs && _jsx("div", { className: "text-base-content/65 text-xs", children: breadcrumbs }),
            _jsxs("div", {
                className: "flex flex-wrap items-start justify-between gap-3",
                children: [
                    _jsxs("div", {
                        className: "flex min-w-0 flex-1 items-start gap-3",
                        children: [
                            leading && _jsx("div", { className: "shrink-0", children: leading }),
                            _jsxs("div", {
                                className: "min-w-0",
                                children: [
                                    _jsx("h1", {
                                        className:
                                            "m-0 font-semibold text-base-content text-xl leading-tight medium:text-2xl",
                                        children: title,
                                    }),
                                    subtitle &&
                                        _jsx("p", {
                                            className: "mt-1 mb-0 text-base-content/70 text-sm",
                                            children: subtitle,
                                        }),
                                ],
                            }),
                        ],
                    }),
                    actions && _jsx("div", { className: "flex flex-wrap items-center gap-2", children: actions }),
                ],
            }),
        ],
    });
}
function MenuIcon() {
    return _jsx("svg", {
        viewBox: "0 0 24 24",
        className: "h-5 w-5 fill-none stroke-current",
        strokeWidth: 1.75,
        "aria-hidden": "true",
        children: _jsx("path", { strokeLinecap: "round", d: "M4 6h16M4 12h16M4 18h16" }),
    });
}
export function ThamrinAppShell({
    brand,
    navItems,
    renderNavLink,
    headerActions,
    sidebarFooter,
    navAriaLabel = "Main navigation",
    children,
    className,
}) {
    const [drawerOpen, setDrawerOpen] = useState(false);
    const drawerId = useId();
    const renderItem = (item) => {
        const itemClassName = cx(
            "flex w-full items-center justify-between gap-2 rounded-selector px-3 py-2 text-left text-sm transition",
            item.active
                ? "bg-primary font-medium text-primary-content"
                : "text-base-content/80 hover:bg-base-200 hover:text-base-content",
        );
        const inner = _jsxs(_Fragment, {
            children: [
                _jsxs("span", {
                    className: "flex min-w-0 items-center gap-2.5",
                    children: [
                        item.icon && _jsx("span", { className: "shrink-0", children: item.icon }),
                        _jsx("span", { className: "truncate", children: item.label }),
                    ],
                }),
                item.badge && _jsx("span", { className: "shrink-0", children: item.badge }),
            ],
        });
        if (renderNavLink) {
            return renderNavLink(item, itemClassName, inner);
        }
        if (item.href) {
            return _jsx("a", {
                href: item.href,
                className: itemClassName,
                "aria-current": item.active ? "page" : undefined,
                onClick: () => {
                    item.onClick?.();
                    setDrawerOpen(false);
                },
                children: inner,
            });
        }
        return _jsx("button", {
            type: "button",
            className: itemClassName,
            "aria-current": item.active ? "page" : undefined,
            onClick: () => {
                item.onClick?.();
                setDrawerOpen(false);
            },
            children: inner,
        });
    };
    return _jsxs("div", {
        className: cx("drawer expanded:drawer-open min-h-screen bg-base-200 text-base-content", className),
        children: [
            _jsx("input", {
                id: drawerId,
                type: "checkbox",
                className: "drawer-toggle",
                checked: drawerOpen,
                onChange: (event) => setDrawerOpen(event.target.checked),
                "aria-label": "Toggle navigation drawer",
            }),
            _jsxs("div", {
                className: "drawer-content flex min-w-0 flex-col",
                children: [
                    _jsxs("header", {
                        className: "navbar sticky top-0 z-20 border-base-300 border-b bg-base-100 px-4 shadow-xs",
                        children: [
                            _jsxs("div", {
                                className: "flex flex-1 items-center gap-2",
                                children: [
                                    _jsx("button", {
                                        type: "button",
                                        "aria-label": "Open navigation menu",
                                        "aria-expanded": drawerOpen,
                                        "aria-controls": drawerId,
                                        onClick: () => setDrawerOpen((prev) => !prev),
                                        className: "btn btn-ghost btn-sm btn-square expanded:hidden",
                                        children: _jsx(MenuIcon, {}),
                                    }),
                                    brand &&
                                        _jsx("div", {
                                            className: "font-semibold text-base expanded:hidden",
                                            children: brand,
                                        }),
                                ],
                            }),
                            headerActions &&
                                _jsx("div", { className: "flex items-center gap-2", children: headerActions }),
                        ],
                    }),
                    _jsx("main", {
                        className: "mx-auto flex w-full max-w-7xl flex-1 flex-col gap-5 p-4 medium:p-6 expanded:p-8",
                        children: children,
                    }),
                ],
            }),
            _jsxs("aside", {
                className: "drawer-side z-30",
                children: [
                    _jsx("label", {
                        htmlFor: drawerId,
                        "aria-label": "Close navigation menu",
                        className: "drawer-overlay",
                    }),
                    _jsxs("div", {
                        className: "flex min-h-full w-64 flex-col border-base-300 border-r bg-base-100",
                        children: [
                            brand &&
                                _jsx("div", {
                                    className:
                                        "flex h-16 items-center border-base-300 border-b px-4 font-semibold text-base",
                                    children: brand,
                                }),
                            _jsx("nav", {
                                "aria-label": navAriaLabel,
                                className: "flex flex-1 flex-col gap-1 p-3",
                                children: _jsx("ul", {
                                    className: "m-0 flex list-none flex-col gap-1 p-0",
                                    children: navItems.map((item) =>
                                        _jsx("li", { children: renderItem(item) }, item.id),
                                    ),
                                }),
                            }),
                            sidebarFooter &&
                                _jsx("div", { className: "border-base-300 border-t p-3", children: sidebarFooter }),
                        ],
                    }),
                ],
            }),
        ],
    });
}
