export const blogPreviewKeys = {
    all: () => ['previews'],
    getPreview: (name: string) => [...blogPreviewKeys.all(), 'getPreview', name],
    getAllPreviews: () => [...blogPreviewKeys.all(), 'getAllPreviews']
}