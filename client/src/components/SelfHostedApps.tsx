import { Avatar, Card, CardBody, CardHeader, Popover, PopoverContent, PopoverTrigger } from "@nextui-org/react";
import { ReactElement } from "react";

export const SelfHostedApps = (): ReactElement => {
    return (
    <Card radius="md" className="italic text-center shadow-lg">
        <CardHeader className="text-lg text-center justify-center items-center">
            ❲Self Hosted Apps❳
        </CardHeader>
        <CardBody className="items-center gap-1">
            <Card className="flex-row gap-2 px-2 w-full py-1">
            <a href="https://blog.zhorander.com"><Avatar radius="md" className="bg-black/50" src="https://djeqr6to3dedg.cloudfront.net/repo-logos/library/ghost/live/logo-1722384580757.png" size="md"/></a>
            <p className="text-display">Ghost Blog</p>
            </Card>
            <Card className="flex-row gap-2 px-2 w-full py-1">
            <a href="https://harbor.zhorander.com"><Avatar radius="md" className="bg-black/50" src="https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse4.mm.bing.net%2Fth%3Fid%3DOIP.omuz-Il0d1-4ktS6jihlVgAAAA%26pid%3DApi&f=1&ipt=0cc29e3a0492d9dceea7d808c3c77514284c4decdba9efbfdf7b2beccc2f8f41&ipo=images" size="md"/></a>
            <p className="text-display">Harbor Instance</p>
            </Card>
            <Card className="flex-row gap-2 w-full px-2 py-1">
            <Popover showArrow placement="bottom">
                <PopoverTrigger>
                <Avatar
                    as="button"
                    radius="md"
                    className="bg-black/50"
                    src="https://wiki.vintagestory.at/images/thumb/8/8a/Gamelogo-vintagestory.png/255px-Gamelogo-vintagestory.png"
                    size="md"
                />
                </PopoverTrigger>
                <PopoverContent>
                <p className="text-display">Server at <code>zhorander.com</code>. Ask me for the password</p>
                </PopoverContent>
            </Popover>
            <p className="text-display">Vintage Story Server</p>
            </Card>
        </CardBody>
        </Card>
    );
}