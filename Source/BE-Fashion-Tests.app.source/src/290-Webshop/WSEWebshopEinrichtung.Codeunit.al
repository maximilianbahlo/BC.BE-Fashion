// [FEATURE]
codeunit 92126 "WSE - Webshop Einrichtung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure WSE_0010_Webshopkanal_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird ein neuer Webshop Kanal angelegt oder ein bereits bestehender Webshopkanal geändert. Dem Webshopkanal werden Dateianhangstypen, Sprachen, Länder und Zeilenarten zugeordnet& ;

        // 

    end;

    // [Test]
    procedure WSE_0020_Zusteller_festlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Jedem Webshopkanal werden die verschiedenen Zusteller zugeordnet, sowie die verschiedenen Zustellerstransportcodes.& ;

        // 

    end;

    // [Test]
    procedure WSE_0030_Zahlungsformen_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es werden je Webshopkanal die verschiedenen Zahlungsformen angelegt.& ;

        // 

    end;

    // [Test]
    procedure WSE_0040_Länder_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es werden für den Webshop die verschiedenen Länder definiert, sowie optional ein EU-Länder-/Regionscode angelegt.& ;

        // 

    end;

    // [Test]
    procedure WSE_0050_Webshopfarben_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es werden die verschiedenen Farben angelegt, die in dem Webshop verwendet werden sollen.& ;& ;

        // 

    end;

    // [Test]
    procedure WSE_0060_HTTP_Einrichtung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird für jeden Webshopkanal eine HTTP Einrichtung vorgenommen. In der HTTP Einrichtung wird die URL verknüpft.& ;

        // 

    end;


}
