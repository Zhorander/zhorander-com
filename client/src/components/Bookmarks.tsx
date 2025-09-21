import { Card, CardBody, CardHeader, Pagination, Table, TableBody, TableCell, TableColumn, TableHeader, TableRow } from "@nextui-org/react";

import { Link } from "@nextui-org/react";

import { ReactElement } from "react";
import { Bookmark } from "../types";
import React from "react";

type BookmarksProps = {
    bookmarks: Bookmark[]
};

export const Bookmarks = ({bookmarks}: BookmarksProps): ReactElement => {
    const [page, setPage] = React.useState<number>(1);
    const rowsPerPage: number = 4;
    const pages = Math.ceil(bookmarks.length / rowsPerPage);
    const items: Bookmark[] = React.useMemo(() => {
        const start = (page - 1) * rowsPerPage;
        const end = start + rowsPerPage;

        return bookmarks ? bookmarks.slice(start, end) : [];
    }, [page, bookmarks]);

    return (
        <Table
            aria-label="Bookmark Table"
            topContent={<h2 className="text-lg text-center italic">❲Bookmarks❳</h2>}
            bottomContent={
                <div className="flex w-full justify-center">
                    <Pagination
                        isCompact
                        showControls
                        showShadow
                        color="secondary"
                        page={page}
                        total={pages}
                        onChange={(page: number) => setPage(page)}
                    />
                </div>
            }
        >
            <TableHeader>
                <TableColumn>People and places doing awesome things</TableColumn>
            </TableHeader>
            <TableBody items={items}>
                {(item) => (
                <TableRow key={item.name}>
                    <TableCell>
                        <Card className="">
                            <CardHeader className="pb-0 pt-2 px-4 flex-col items-start">
                                <h4 className="font-bold text-large">
                                    <Link color="secondary" href={item.link} isExternal={true}>{item.name}</Link>
                                </h4> 
                            </CardHeader>
                            <CardBody className="overflow-visible py-2">
                                <p className="text-tiny font-bold">{item.about}</p>
                            </CardBody>
                        </Card>
                    </TableCell>
                </TableRow>
                )}
            </TableBody>
        </Table>
    );
}