export const bookmarkKeys = {
    all: () => ['bookmarks'],
    getBookmark: (name: string) => [...bookmarkKeys.all(), 'getBookmark', name],
    getAllBookmarks: () => [...bookmarkKeys.all(), 'getAllBookmarks']
}