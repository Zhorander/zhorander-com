import { Card, CardBody, CardFooter, CardHeader } from "@nextui-org/react";
import { Bookmarks } from "../../components/Bookmarks";
import { useQuery } from "@tanstack/react-query";
import { bookmarkKeys } from "../../services/bookmarkKeys";
import { blogPreviewKeys } from "../../services/blogPreviewKeys";
import { getAllBookmarks } from "../../services/bookmark";
import { useState } from "react";
import { Bookmark, Preview } from "../../types";
import { SelfHostedApps } from "../../components/SelfHostedApps";
import { BlogPreview } from "../../components/BlogPreview";
import { getAllPreviews } from "../../services/blogPreview";

export default function HomePage() {
    const [bookmarks, setBookmarks] = useState<Bookmark[]>([]);
    const [previews, setPreviews] = useState<Preview[]>([]);
    const queryResult = useQuery({queryKey:bookmarkKeys.getAllBookmarks(), queryFn: () => getAllBookmarks()});
    const previewQueryResult = useQuery({queryKey:blogPreviewKeys.getAllPreviews(), queryFn: () => getAllPreviews()});
    if (queryResult.isSuccess && bookmarks !== queryResult.data) {
      setBookmarks(queryResult.data);
    }
    if (previewQueryResult.isSuccess && previews !== previewQueryResult.data) {
      setPreviews(previewQueryResult.data);
    }
    return (
        <div className='py-8 px-8 md:h-full lg:h-full sm:h-full'>
          <div className="flex flex-col items-center justify-center gap-8">
            <Card className="italic lg:w-3/4 sm:w-10/12 rounded text-center shadow-lg px-4">
            “Any given man sees only a tiny portion of the total truth, and very often, in fact almost perpetually, he deliberately deceives himself about that little precious fragment as well. A portion of him turns against him and acts like another person, defeating him from inside. A man inside a man. Which is no man at all.”
              <CardFooter>
            ― Philip K. Dick, A Scanner Darkly
              </CardFooter>
            </Card>
            <div className="grid lg:grid-cols-2 sm:grid-cols-1 gap-4 w-3/4">
              <Card className="">
                <CardHeader className="text-center justify-center items-center">
                  <h1 className="text-lg text-center italic">❲Wes Þu Hal!❳</h1>
                </CardHeader>
                <CardBody className="px-8">
                  <div className="py-4 px-8">
                    <p>Welcome to my spot! My name's Elias and I'm a research scientist based in Albuquerque, New Mexico.</p>
                    <p className="py-4">I am currently enjoying things like reading, backpacking, and learning old english and german.</p>
                    <p className="">I'm even currently taking an old english class at the Ancient Language Institute. It's a blast so far!</p>
                  </div>
                </CardBody>
              </Card>
              <div className="flex flex-col gap-4 row-span-3 w-4/5 justify-self-end">
                {queryResult.isSuccess ? <Bookmarks bookmarks={bookmarks}/> : <Bookmarks bookmarks={[]}/>}
                <SelfHostedApps/>
              </div>
              <div className="py-2">
                {previewQueryResult.isSuccess ? <BlogPreview previews={previews}/> : <BlogPreview previews={[]}/>}
              </div>
            </div>
         </div>
        </div>
    );
}
