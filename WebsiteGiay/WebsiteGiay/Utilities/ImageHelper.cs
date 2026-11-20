namespace WebsiteGiay.Utilities
{
    public static class ImageHelper
    {
        private static string imageDirectory = Path.Combine(Directory.GetCurrentDirectory(), "images");
        private const string Placeholder = "/images/product-placeholder.svg";

        public static void ConfigureRoot(string contentRoot)
        {
            imageDirectory = Path.GetFullPath(Path.Combine(contentRoot, "images"));
        }

        public static string? ResolveImagePath(string? hinhAnh)
        {
            if (string.IsNullOrWhiteSpace(hinhAnh))
            {
                return Placeholder;
            }

            var path = hinhAnh.Trim();
            if (path.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                path.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
            {
                return path;
            }

            path = path.Replace("\\", "/");
            if (!path.StartsWith("images/", StringComparison.OrdinalIgnoreCase) &&
                !path.StartsWith("/images/", StringComparison.OrdinalIgnoreCase))
            {
                path = $"images/{path.TrimStart('/')}";
            }
            else
            {
                path = path.TrimStart('/');
            }

            var relative = path.Substring("images/".Length).Replace('/', Path.DirectorySeparatorChar);
            var filename = Path.GetFullPath(Path.Combine(imageDirectory, relative));
            var prefix = imageDirectory.TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
            return filename.StartsWith(prefix, StringComparison.OrdinalIgnoreCase) && File.Exists(filename)
                ? $"/{path}" : Placeholder;
        }
    }
}


