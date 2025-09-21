import { Card, CardBody, CardHeader, Listbox, ListboxItem } from "@nextui-org/react";
import { ReactElement } from "react";
import { Preview } from "../types";
import { Link } from "react-router-dom";

type BlogPreviewProps = {
    previews: Preview[]
};

export const BlogPreview = ({previews}: BlogPreviewProps): ReactElement => {
    const items = previews && previews.length > 0 ? previews.slice(0,4) : [];
    return (
    <div>
        <Card
        className=""
        aria-label="blog preview"
        >
            <CardHeader className="text-center justify-center items-center">
                <h2 className="text-lg italic text-center font-display">❲Recent Posts❳</h2>
            </CardHeader>
            <CardBody className="px-4">
                <Listbox items={items}>
                {(item: Preview) => {
                const parsedDate = new Date(item.date);
                return (
                <ListboxItem key={item.id} className="">
                    <Link to={item.link} className="text-md italic"><div className="flex grid grid-cols-2">
                        <div className="justify-self-start underline">➤ {item.title}</div>
                        <div className="justify-self-end">{parsedDate.toDateString()}</div></div></Link>
                </ListboxItem>
                )}}
                </Listbox>
            </CardBody>
        </Card>
    </div>
    );
}