/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
table 5407803 "BET FN Inventory Rstkg Lns"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 05.10.2018 - #1205 Feld 63411 User ID: Code20 => Code50

    Caption = 'Inventory Restacking Lines';
    DataCaptionFields = "Item No.";
    DrillDownPageID = "BET FN Inventory Rstkg Lns";
    LookupPageID = "BET FN Inventory Rstkg Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(7; "From Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'From Location';
            TableRelation = Location;
        }
        field(8; "To Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'To Location';
            TableRelation = Location;
        }
        field(9; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Description = 'AC FLB 210207';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(11; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'AC FLB 220207, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(12; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'AC FLB 220207';
            Editable = false;
            TableRelation = Vendor;
        }
        field(13; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'AC FLB 220207';
        }
        field(14; "Vendor Item Form"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Form';
            Description = 'AC FLB 220207';
        }
        field(15; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(16; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(17; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(18; "Colour Text"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Colour Code" = field(Colour),
                                                                                "Item No." = field("Item No.")));
            Caption = 'Colour Description';
            Description = 'AC FLB 220207';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'AC FLB 220207';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Description = 'AC FLB 220207';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Description = 'AC FLB 270207, beterna CLI 05.10.18';
            NotBlank = true;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(22; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Description = 'AC FLB 270207';
        }
        field(23; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            Description = 'AC FLB 270207';
        }
        field(24; "First Printing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printing Date';
            Description = 'AC FLB 010307';
        }
        field(25; "Ident No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ident No.';
            Description = 'BEDAV LOS 090717';
            TableRelation = "BET FN Identification Card";
        }
    }

    keys
    {
        key(Key1; "Item No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "From Location")
        {
            SumIndexFields = Quantity;
        }
        key(Key3; "Item No.", "Variant Code", "To Location")
        {
            SumIndexFields = Quantity;
        }
        key(Key4; "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size)
        {
        }
        key(Key5; "User ID", "Item No.")
        {
            SumIndexFields = Quantity;
        }
        key(Key6; "User ID", "From Location")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        InventoryRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
    begin
        TestField("Item No.");
        if "Line No." = 0 then begin
            InventoryRestackingLines_LT.Reset();
            InventoryRestackingLines_LT.SetRange("Item No.", "Item No.");
            if InventoryRestackingLines_LT.FindLast() then
                "Line No." := InventoryRestackingLines_LT."Line No." + 1
            else
                "Line No." := 1;
        end;
    end;

    procedure SendOrderPerMail(recPar: Record Location)
    // var
    //     MailCULoc: Codeunit Mail;
    //     Usersetup_lt: Record "User Setup";
    //     InventoryRestackingLines: Record "Inventory Restacking Lines";
    //     PurchAndPaySetupLoc: Integer;
    //     CompanyInfoLoc: Record "Company Information";
    //     CountryLoc: Record "Country/Region";
    //     LF: Char;
    //     CR: Char;
    //     Window_L: Dialog;
    //     Text70099D: Label 'Sehr geehrte Damen und Herren,';
    //     Text70100D: Label 'Anbei erhalten Sie die Umschichtungsanweisung von User: ';
    //     Text70101D: Label 'betreffende Filiale:';
    //     Text70103D: Label 'Wir bitten um kurze Bestätigung der durchgeführten Umlagerung.';
    //     Text70106D: Label 'Mit freundlichen Grüssen';
    //     PurchaserLoc: Record "Salesperson/Purchaser";
    //     Text70005: Label 'Bitte warten...\Email wird gesendet...';
    begin
        Error('Neu lösen');
        /*
        Window_L.Open(Text70005);
        recPar.TestField("E-Mail");
        InventoryRestackingLines.Reset();
        InventoryRestackingLines.SetCurrentKey("User ID","From Location");
        InventoryRestackingLines.SetRange("User ID",USERID);
        InventoryRestackingLines.SetRange("From Location",recPar.Code);
        
        Report.Run(65502,false,false,InventoryRestackingLines);
        PurchAndPaySetupLoc.Get();
        Usersetup_lt.Get(UserId());
        
        Sleep(5000);
        LF := 10;
        CR := 13;
        
        MailCULoc.AddBodyline(Text70099D);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Text70100D + USERID);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Text70101D);
        MailCULoc.AddBodyline(Text70102D);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        CompanyInfoLoc.Get();
        MailCULoc.AddBodyline('       ' + recPar.Name +'       (' + recPar.Code+')');
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline('       ' + recPar.Address);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline('       ' + recPar.City + ' ' + recPar."Post Code");
        MailCULoc.AddBodyline(Format(CR));
        CountryLoc.Get(CompanyInfoLoc."Country/Region Code");
        MailCULoc.AddBodyline('       ' + CountryLoc.Name);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Text70103D);
        MailCULoc.AddBodyline(Text70104D);
        MailCULoc.AddBodyline(Text70105D);
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Format(CR));
        MailCULoc.AddBodyline(Text70106D);
        MailCULoc.AddBodyline(Format(CR));
        
        //MailCULoc.AddBodyline(PurchaserLoc.Name);
        
        MailCULoc.NewMessage(recPar."E-Mail",'','Umschichtung','',PurchAndPaySetupLoc."PDF String Create Reg. Restack" +
                             Format(recPar.Code + USERID + DELCHR(Format(WORKDATE),'=','.')) + '.pdf',false);
        
        
        Window_L.Close();
        */

    end;
}

