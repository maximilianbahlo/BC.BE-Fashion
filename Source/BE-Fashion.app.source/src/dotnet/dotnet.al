#if ONPREM
/// <summary>
/// Contains all .NET references of the application
/// .
/// Modules: [dotnet]
/// </summary>
dotnet
{
    assembly("System.Drawing")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b03f5f7f11d50a3a';

        type("System.Drawing.RotateFlipType"; "RotateFlipType")
        {
        }

        type("System.Drawing.Image"; "Image")
        {
        }

        // Be-Fashion ..
        type(System.Drawing.Drawing2D.InterpolationMode; InterpolationMode)
        {
        }
        type(System.Drawing.Drawing2D.SmoothingMode; SmoothingMode)
        {
        }
        // .. Be-Fashion   
    }
}
#endif