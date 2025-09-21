import {
    Navbar as NextUINavbar,
    NavbarContent,
    NavbarItem,
} from "@nextui-org/navbar";

import { Link } from "@nextui-org/link";
import React from "react";
import { Image, NavbarBrand } from "@nextui-org/react";

export const Navbar = (): React.ReactElement => {
    return (
    <NextUINavbar className="bg-primary">
        <NavbarBrand>
            <Image
                alt="Elias' Spot"
                src="/elias_spot2.png"
            />
        </NavbarBrand>
        <NavbarContent className="sm:flex gap-4" justify="center">
            <NavbarItem>
                <Link color="foreground" href="/">
                    Home
                </Link>
            </NavbarItem>
            <NavbarItem>
                <Link color="foreground" href="https://blog.zhorander.com">
                    Blog
                </Link>
            </NavbarItem>
            <NavbarItem>
                <Link color="foreground" href="/about">
                    About
                </Link>
            </NavbarItem>
        </NavbarContent>
        <NavbarContent justify="end">
            <NavbarItem>
                <div className="flex flex-row gap-1">
                <a href="https://github.com/Zhorander"><img className="w-6 h-6" src="/github.svg"/></a>
                <a href="https://www.linkedin.com/in/elias-flores-58471970/"><img className="w-6 h-6" src="/linkedin.svg"/></a>
                <a href="https://www.goodreads.com/user/show/177564557-elias-flores"><img className="w-6 h-6" src="/goodreads.svg"/></a>
                </div>
            </NavbarItem>
        </NavbarContent>
    </NextUINavbar>
    );
}