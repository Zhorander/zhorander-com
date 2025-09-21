export const bookmarkUrls = {
    getBookmark: (name: string): string => `/bookmarks/get/${name}`,
    getAllBookmarks: (): string => "/bookmarks/all"
}