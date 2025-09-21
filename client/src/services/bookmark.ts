import axiosInstance from "./axiosInstance";
import { bookmarkUrls } from "./bookmarkUrls";
import { Bookmark } from "../types";

export const getAllBookmarks = async (): Promise<Bookmark[]> => {
    const {data: response} = await axiosInstance
        .get<Bookmark[]>(bookmarkUrls.getAllBookmarks())
        .catch((err: {message: string}) => {
            err.message = "Error getting bookmarks";
            throw err;
        });
    return response;
}