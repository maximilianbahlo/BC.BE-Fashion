/// <summary>
/// Process tests for WSE.
/// [FEATURE] [be-commerce]
/// </summary>
codeunit 92126 "WSE - Webshop Einrichtung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        BETFNLibraryWebshop: Codeunit "BET FN Library - Webshop";

    [Test]
    procedure WSE_0010_Webshopkanal_definieren()
    var
        BETFNWSChannel: Record "BET FN WS Channel";
        BETFNHTTPSetup: Record "BET FN HTTP Setup";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create a webshop channel with an assigned http setup etc.

        // WSE_0010_Webshopkanal_definieren
        // Es wird ein neuer Webshop Kanal angelegt oder ein bereits bestehender Webshopkanal geändert. Dem Webshopkanal werden Dateianhangstypen, Sprachen, Länder und Zeilenarten zugeordnet& ;

        // WSE_0020_Zusteller_festlegen
        // Jedem Webshopkanal werden die verschiedenen Zusteller zugeordnet, sowie die verschiedenen Zustellerstransportcodes.

        // WSE_0030_Zahlungsformen_definieren()
        // Es werden je Webshopkanal die verschiedenen Zahlungsformen angelegt.

        // WSE_0040_Länder_definieren
        // Es werden für den Webshop die verschiedenen Länder definiert, sowie optional ein EU-Länder-/Regionscode angelegt.

        // WSE_0050_Webshopfarben_definieren
        // Es werden die verschiedenen Farben angelegt, die in dem Webshop verwendet werden sollen.

        // WSE_0060_HTTP_Einrichtung
        // Es wird für jeden Webshopkanal eine HTTP Einrichtung vorgenommen. In der HTTP Einrichtung wird die URL verknüpft.

        // [WHEN]
        BETFNLibraryWebshop.CreateFullWebshopSetup(BETFNWSChannel);

        // [THEN] full webshop setup exists
        BETFNWSChannel.TestField("Order Type Webshop");
        BETFNWSChannel.TestField("Sales Location Code Webshop");

        BETFNHTTPSetup.Get(BETFNWSChannel.Code);
        CheckHTTPSetup(BETFNHTTPSetup);

    end;

    /// <summary>
    /// Check if http setup is complete.
    /// </summary>
    /// <param name="BETFNHTTPSetup"></param>
    local procedure CheckHTTPSetup(var BETFNHTTPSetup: Record "BET FN HTTP Setup")
    begin
        BETFNHTTPSetup.TestField("Update Item Command");
        BETFNHTTPSetup.TestField("Activate Item Request");
        BETFNHTTPSetup.TestField("Update Stock Command");
        BETFNHTTPSetup.TestField("Activate Stock Request");
        BETFNHTTPSetup.TestField("Update Price Command");
        BETFNHTTPSetup.TestField("Activate Price Request");
        BETFNHTTPSetup.TestField("Update Dyn.Attribute Command");
        BETFNHTTPSetup.TestField("Activate Dyn.Attribute Request");
        BETFNHTTPSetup.TestField("Update Brand Command");
        BETFNHTTPSetup.TestField("Activate Brand Request");
        BETFNHTTPSetup.TestField("Update Shop Category Command");
        BETFNHTTPSetup.TestField("Activate ShopCategory Request");
        BETFNHTTPSetup.TestField("Update Contact Command");
        BETFNHTTPSetup.TestField("Activate Contact Request");
        BETFNHTTPSetup.TestField("Update Sale Cancel Command");
        BETFNHTTPSetup.TestField("Activate Sales Cancel Request");
        BETFNHTTPSetup.TestField("Update Sale Cancel Res.Command");
        BETFNHTTPSetup.TestField("Activate SaleCancReset Request");
        BETFNHTTPSetup.TestField("Update Sale Shipped Command");
        BETFNHTTPSetup.TestField("Activate Sale Shipped Request");
        BETFNHTTPSetup.TestField("Update Sale Return Command");
        BETFNHTTPSetup.TestField("Activate Sale Return Request");
        BETFNHTTPSetup.TestField("Update Voucher Command");
        BETFNHTTPSetup.TestField("Activate Voucher Request");
        BETFNHTTPSetup.TestField("Update Discount Reason Command");
        BETFNHTTPSetup.TestField("Activate Disc.Reason Request");
        BETFNHTTPSetup.TestField("Update CreditMemo Post Command");
        BETFNHTTPSetup.TestField("Activate Credit Memo Request");
        BETFNHTTPSetup.TestField("Update Stock Doc. Command");
        BETFNHTTPSetup.TestField("Activate Stock Doc. Request");
        BETFNHTTPSetup.TestField("Update Freetext Attr. Command");
        BETFNHTTPSetup.TestField("Activate Freetext Attr.Request");
        BETFNHTTPSetup.TestField("Update Web Doc Process Command");
        BETFNHTTPSetup.TestField("Activate Web Doc Process Req.");
        BETFNHTTPSetup.TestField("Update Location Command");
        BETFNHTTPSetup.TestField("Activate Location Request");
        BETFNHTTPSetup.TestField("Update Sale Invoiced Command");
        BETFNHTTPSetup.TestField("Activate Sale Invoiced Request");
        BETFNHTTPSetup.TestField("Send HTTP Requests");
    end;


}
