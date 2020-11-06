/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
dotnet
{
    assembly("mscorlib")
    {
        type("System.IO.FileStream"; "FileStream")
        {
        }

        type("System.IO.FileMode"; "FileMode")
        {
        }

        type("System.Array"; "Array")
        {
        }

        type("System.IO.MemoryStream"; "MemoryStream")
        {
        }

        type("System.Convert"; "Convert")
        {
        }

        type("System.Environment"; "Environment")
        {
        }

        type("System.IO.Directory"; "Directory")
        {
        }

        type("System.Collections.Generic.List`1"; "List_Of_T")
        {
        }

        type("System.Object"; "Object")
        {
        }

        type("System.IO.Stream"; "Stream")
        {
        }

        type("System.IO.StreamReader"; "StreamReader")
        {
        }

        type("System.EventArgs"; "EventArgs")
        {
        }

        type("System.Text.Encoding"; "Encoding")
        {
        }

        type("System.IO.StreamWriter"; "StreamWriter")
        {
        }

        type("System.IO.File"; "File")
        {
        }

        type("System.IO.Path"; "Path")
        {
        }

        type("System.String"; "String")
        {
        }

        type("System.Text.UTF8Encoding"; "UTF8Encoding")
        {
        }

        type("System.Char"; "Char")
        {
        }

        type("System.Security.Cryptography.SHA512Managed"; "SHA512Managed")
        {
        }
    }

    assembly("System.Drawing")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b03f5f7f11d50a3a';

        type("System.Drawing.Printing.PrintDocument"; "PrintDocument")
        {
        }

        type("System.Drawing.Bitmap"; "Bitmap")
        {
        }

        type("System.Drawing.RotateFlipType"; "RotateFlipType")
        {
        }

        type("System.Drawing.Imaging.ImageFormat"; "ImageFormat")
        {
        }

        type("System.Drawing.Printing.StandardPrintController"; "StandardPrintController")
        {
        }

        type("System.Drawing.Printing.PrintController"; "PrintController")
        {
        }

        type("System.Drawing.Printing.PrintEventArgs"; "PrintEventArgs")
        {
        }

        type("System.Drawing.Printing.PrintPageEventArgs"; "PrintPageEventArgs")
        {
        }

        type("System.Drawing.Image"; "Image")
        {
        }

        type("System.Drawing.Printing.QueryPageSettingsEventArgs"; "QueryPageSettingsEventArgs")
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

        type("System.Diagnostics.Process"; "Process")
        {
        }

        type("System.Net.FtpWebRequest"; "FtpWebRequest")
        {
        }

        type("System.Net.FtpWebResponse"; "FtpWebResponse")
        {
        }

        type("System.Net.NetworkCredential"; "NetworkCredential")
        {
        }

        type("System.Uri"; "Uri")
        {
        }

        type("System.UriKind"; "UriKind")
        {
        }

        type("System.Net.FtpStatusCode"; "FtpStatusCode")
        {
        }

        type("System.Collections.Specialized.NameValueCollection"; "NameValueCollection")
        {
        }

        type("System.Net.WebProxy"; "WebProxy")
        {
        }

        type("System.Net.Dns"; "Dns")
        {
        }

        type("System.Net.IPHostEntry"; "IPHostEntry")
        {
        }

        type("System.Media.SystemSounds"; "SystemSounds")
        {
        }

        type("System.Text.RegularExpressions.Regex"; "Regex")
        {
        }

        type("System.Text.RegularExpressions.RegexOptions"; "RegexOptions")
        {
        }
    }

    assembly("System.Windows.Forms")
    {
        Version = '2.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';

        type("System.Windows.Forms.PrintPreviewControl"; "PrintPreviewControl")
        {
        }

        type("System.Windows.Forms.Application"; "Application")
        {
        }
    }

    assembly("System.Xml")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';

        type("System.Xml.XmlDocument"; "XmlDocument")
        {
        }

        type("System.Xml.XmlNode"; "XmlNode")
        {
        }

        type("System.Xml.XmlNodeList"; "XmlNodeList")
        {
        }
        type(System.Xml.XmlNameTable; XmlNameTable)
        {
        }
    }

    assembly("System.Data")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';

        type("System.Data.SqlClient.SqlConnection"; "SqlConnection")
        {
        }

        type("System.Data.SqlClient.SqlCommand"; "SqlCommand")
        {
        }

        type("System.Data.ConnectionState"; "ConnectionState")
        {
        }

        type("System.Data.SqlClient.SqlDataReader"; "SqlDataReader")
        {
        }

        type("System.Data.SqlClient.SqlInfoMessageEventArgs"; "SqlInfoMessageEventArgs")
        {
        }

        type("System.Data.StateChangeEventArgs"; "StateChangeEventArgs")
        {
        }
    }

    assembly("System.Management")
    {
        Version = '4.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b03f5f7f11d50a3a';

        type("System.Management.SelectQuery"; "SelectQuery")
        {
        }

        type("System.Management.ManagementObjectSearcher"; "ManagementObjectSearcher")
        {
        }

        type("System.Management.ManagementObjectCollection"; "ManagementObjectCollection")
        {
        }

        type("System.Management.ManagementObjectCollection+ManagementObjectEnumerator"; "ManagementObjectCollection_ManagementObjectEnumerator")
        {
        }

        type("System.Management.ManagementObject"; "ManagementObject")
        {
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.CodeViewer")
    {
        type("Microsoft.Dynamics.Nav.Client.CodeViewer.CodeViewerControl"; "Microsoft.Dynamics.Nav.Client.CodeViewer")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.BusinessChart")
    {
        type("Microsoft.Dynamics.Nav.Client.BusinessChart.BusinessChartAddIn"; "Microsoft.Dynamics.Nav.Client.BusinessChart")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.FlowIntegration")
    {
        type("Microsoft.Dynamics.Nav.Client.FlowIntegration.IFlowIntegration"; "Microsoft.Dynamics.Nav.Client.FlowIntegration")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.OAuthIntegration")
    {
        type("Microsoft.Dynamics.Nav.Client.OAuthIntegration.OAuthIntegration"; "Microsoft.Dynamics.Nav.Client.OAuthIntegration")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.PageReady")
    {
        type("Microsoft.Dynamics.Nav.Client.PageReady.IPageReady"; "Microsoft.Dynamics.Nav.Client.PageReady")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.PingPong")
    {
        type("Microsoft.Dynamics.Nav.Client.PingPong.PingPongAddIn"; "Microsoft.Dynamics.Nav.Client.PingPong")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.PowerBIManagement")
    {
        type("Microsoft.Dynamics.Nav.Client.PowerBIManagement.PowerBIManagement"; "Microsoft.Dynamics.Nav.Client.PowerBIManagement")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.RoleCenterSelector")
    {
        type("Microsoft.Dynamics.Nav.Client.RoleCenterSelector.IRoleCenterSelector"; "Microsoft.Dynamics.Nav.Client.RoleCenterSelector")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.SocialListening")
    {
        type("Microsoft.Dynamics.Nav.Client.SocialListening.ISocialListening"; "Microsoft.Dynamics.Nav.Client.SocialListening")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.TimelineVisualization")
    {
        type("Microsoft.Dynamics.Nav.Client.TimelineVisualization.InteractiveTimelineVisualizationAddIn"; "Microsoft.Dynamics.Nav.Client.TimelineVisualization")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.VideoPlayer")
    {
        type("Microsoft.Dynamics.Nav.Client.VideoPlayer.IVideoPlayer"; "Microsoft.Dynamics.Nav.Client.VideoPlayer")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.WebPageViewer")
    {
        type("Microsoft.Dynamics.Nav.Client.WebPageViewer.IWebPageViewer"; "Microsoft.Dynamics.Nav.Client.WebPageViewer")
        {
            IsControlAddIn = true;
        }
    }

    assembly("Microsoft.Dynamics.Nav.Client.WelcomeWizard")
    {
        type("Microsoft.Dynamics.Nav.Client.WelcomeWizard.IWelcomeWizard"; "Microsoft.Dynamics.Nav.Client.WelcomeWizard")
        {
            IsControlAddIn = true;
        }
    }

    // assembly("Beterna.NavAddins.Xpansion")
    // {

    //     Version = '2.0.0.1';
    //     Culture = 'neutral';
    //     PublicKeyToken = 'b43dcd1e9b11a8fc';

    //     type("Beterna.NavAddins.Xpansion.IXpansion"; "Beterna.NavAddins.Xpansion")
    //     {
    //         IsControlAddIn = true;
    //     }
    // }

}
