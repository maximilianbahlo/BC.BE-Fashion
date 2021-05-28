#if ONPREM
/// <summary>
/// Contains all .NET references of the application
/// .
/// Modules: [dotnet]
/// </summary>
dotnet
{
    assembly("mscorlib")
    {
        type("System.Collections.Generic.List`1"; "List_Of_T")
        {
        }
    }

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

    assembly("System")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';

        type("System.Net.FtpWebRequest"; "FtpWebRequest")
        {
        }

        type("System.Net.FtpWebResponse"; "FtpWebResponse")
        {
        }

        type("System.Net.FtpStatusCode"; "FtpStatusCode")
        {
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.PingPong")
    {
        type("Microsoft.Dynamics.Nav.Client.PingPong.PingPongAddIn"; "Microsoft.Dynamics.Nav.Client.PingPong")
        {
            IsControlAddIn = true;
        }
    }
}
#endif