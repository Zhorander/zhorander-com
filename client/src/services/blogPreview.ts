import axiosInstance from "./axiosInstance";
import { blogPreviewUrls } from "./blogPreviewUrls";
import { Preview } from "../types";

export const getAllPreviews = async (): Promise<Preview[]> => {
    const {data: response} = await axiosInstance
        .get<Preview[]>(blogPreviewUrls.getAllPreviews())
        .catch((err: {message: string}) => {
            err.message = "Error getting previews";
            throw err;
        });
    return response;
}