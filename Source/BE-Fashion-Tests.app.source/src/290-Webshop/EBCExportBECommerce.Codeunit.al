// [FEATURE]
codeunit 92123 "EBC - Export BE-Commerce"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EBC_0010_Daten_anlegenändern()
    begin
        // [FEATURE]
        // [SCENARIO]
        // In NAV werden Daten/Datensätze neu angelegt, beziehungsweise geändert.& ;

        // 

    end;

    // [Test]
    procedure EBC_0020_Shop_informieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Gemäß der HTTP Einrichtung wird ein Ping an den Shop übertragen und somit informiert, dass neue Daten vorliegen bzw. Daten geädert wurden.& ;

        // 

    end;

    // [Test]
    procedure EBC_0030_Daten_durch_den_Shop_abholen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die neu angelegten/geänderten Daten werden via Webservice durch den Shop abgeholt.

        // 

    end;


}
