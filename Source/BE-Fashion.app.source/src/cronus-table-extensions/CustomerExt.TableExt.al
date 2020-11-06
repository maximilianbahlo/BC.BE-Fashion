/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407851 "Customer Ext" extends Customer
{
    // Fashion Key: Head Establishment,Branch No.
    // 
    // Fashion EDI, KS, WHS
    // 
    // BEDAV LT 27.04.15 Field 5079460
    // BEDAV SF 14.03.16 Field 5079247..5079252, Feld "Head Establishment" --> Table Relation erweitert
    //                   Key : Head Establishment,Organization Unit No.,Customer Structure Sorting,Branch No.
    // BEDAV FL 30.03.16 Feld 5079460 "Not print Package Content List" --> Verwendung im Waage Prozess --> Druck Paketinhaltsliste
    // BEDAV CZ 24.05.16 Felder 5079445..5079458 gelöscht
    // BEDAV LT 21.06.16 Art der RG-Zustellung -->Prüfung EDI Partner nur Art RG-Zustellung EDI angehakt ist
    // BEDAV FD 26.01.17 Field 5407701 Customer Block Reason Code, Änderung in CU5138653 mit Subscriber Event abgefangen
    //                   Field 5407702 Customer Block Reason Description
    // beterna KWE 16.08.2019 - OnDelete() in COD5407802 ausgelagert
    // beterna CLI 06.09.19 #1342 Funktionsaufruf in Country/Region Code - OnValidate angepasst

    // Alte FN Keys:
    // key(Key16; "Head Establishment", "Branch No.")
    // {
    // }
    // key(Key17; "Head Establishment", "Organization Unit No.", "Customer Structure Sorting", "Branch No.")
    // {
    // }

    fields
    {
        field(5079243; "Only One Shipment allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
        }
        field(5079245; "Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("Transfer Customer") then
                    if not "Transfer Customer" then
                        Validate("Transfer Cust. Location Code", '');
            end;
        }
        field(5079246; "Transfer Cust. Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("Transfer Cust. Location Code") then
                    Validate("Transfer Customer", "Transfer Cust. Location Code" <> '');
            end;
        }
        field(5079247; "Is Head Establishment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Head Establishment';
            Description = 'FN KS SF 14.03.16 Struktur';

            trigger OnValidate()
            var
                ShipToAddress_LT: Record "Ship-to Address";
                CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
            begin
                // Fashion KS BEDAV SF 14.03.16 Struktur
                if "Is Head Establishment" then
                    if "Head Establishment" = '' then
                        "Head Establishment" := "No."
                    else
                        TestField("Head Establishment", "No.");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);

                if ("Head Establishment" <> "No.")
                   and (xRec."Head Establishment" <> Rec."Head Establishment")
                then begin
                    ShipToAddress_LT.Reset();
                    ShipToAddress_LT.SetRange("Customer No.", "Head Establishment");
                    ShipToAddress_LT.SetRange("Distribution Center", true);
                    if not ShipToAddress_LT.IsEmpty() then
                        CustomerStructureMgt_LC.SetDCAddress(Rec);
                end;
            end;
        }
        field(5079248; "Is Organization Unit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Organization Unit';
            Description = 'FN KS SF 14.03.16 Struktur';

            trigger OnValidate()
            var
                ShipToAddress_LT: Record "Ship-to Address";
                CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
            begin
                // Fashion KS BEDAV SF 14.03.16 Struktur
                if "Is Organization Unit" then
                    if "Organization Unit No." = '' then
                        "Organization Unit No." := "No."
                    else
                        TestField("Organization Unit No.", "No.");
                TestField("Head Establishment");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);

                if ("Organization Unit No." <> "No.")
                   and (xRec."Organization Unit No." <> Rec."Organization Unit No.")
                then begin
                    ShipToAddress_LT.Reset();
                    ShipToAddress_LT.SetRange("Customer No.", "Organization Unit No.");
                    ShipToAddress_LT.SetRange("Distribution Center", true);
                    if not ShipToAddress_LT.IsEmpty() then
                        CustomerStructureMgt_LC.SetDCAddress(Rec);
                end;
            end;
        }
        field(5079249; "Is Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Customer';
            Description = 'FN KS SF 14.03.16 Struktur';

            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
            begin
                // Fashion KS BEDAV SF 14.03.16 Struktur
                TestField("Head Establishment");
                TestField("Organization Unit No.");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);
            end;
        }
        field(5079250; "Organization Unit No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Organization Unit No.';
            Description = 'FN KS SF 14.03.16 Struktur';
            TableRelation = Customer."No." WHERE("Is Organization Unit" = CONST(true));

            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
            begin
                // Fashion KS BEDAV SF 14.03.16 Struktur
                CustomerStructureMgt_LC.SetDCAddress(Rec);

                // prüfen ob IsKunde gleich gesetzt werden kann
                if ("Organization Unit No." <> "No.") and
                   ("Head Establishment" <> "No.") and
                   ("Organization Unit No." <> '') and
                   ("Head Establishment" <> '')
                then
                    Validate("Is Customer", true);
            end;
        }
        field(5079251; "Division No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division No.';
            Description = 'FN KS SF 14.03.16 Struktur';
        }
        field(5079252; "Customer Structure Sorting"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Structure Sorting';
            Description = 'FN KS SF 14.03.16 Struktur';
            InitValue = 90;
        }
        field(5079259; "Type of Send Cr.Memo"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Send Cr.Memo';
            Description = 'FN SF 24.03.16';
            TableRelation = "Type of Send Document" WHERE(Type = CONST("Cr.Memo"));

            trigger OnValidate()
            var
                TypeofSendDocument_LT: Record "Type of Send Document";
                EDIPartner_LT: Record "EDI Partner";
            begin
                if "Type of Send Cr.Memo" <> '' then begin
                    TypeofSendDocument_LT.Get("Type of Send Cr.Memo");
                    case TypeofSendDocument_LT.Type of
                        TypeofSendDocument_LT.Type::"Cr.Memo":
                            //BEDAV LT 21.06.16 Bedingung
                            if TypeofSendDocument_LT.EDI then begin
                                TestField("EDI Partner Code");
                                EDIPartner_LT.Get("EDI Partner Code");
                                // vll. Testfield auf Out Invoic?
                            end;
                    end;
                end;
            end;
        }
        field(5079260; "Type of Send Invoice"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Send Invoice';
            Description = 'FN SF 24.03.16';
            TableRelation = "Type of Send Document" WHERE(Type = CONST(Invoice));

            trigger OnValidate()
            var
                TypeofSendDocument_LT: Record "Type of Send Document";
                EDIPartner_LT: Record "EDI Partner";
            begin
                if "Type of Send Invoice" <> '' then begin
                    TypeofSendDocument_LT.Get("Type of Send Invoice");
                    case TypeofSendDocument_LT.Type of
                        TypeofSendDocument_LT.Type::Invoice:
                            //BEDAV LT 21.06.16 Bedingung
                            if TypeofSendDocument_LT.EDI then begin
                                TestField("EDI Partner Code");
                                EDIPartner_LT.Get("EDI Partner Code");
                                // vll. Testfield auf Out Invoic?
                            end;
                    end;
                end;
            end;
        }
        field(5079261; "Package List"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Package List';
            Description = 'FN WHS FL 30.03.16';
            OptionCaption = ' ,Label,Document,Label and Document';
            OptionMembers = " ",Label,Document,"Label and Document";
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = Agent;
        }
        field(5079364; "Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner,Diverse';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner",Diverse;
        }
        field(5079365; "Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "Head Establishment"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Head Establishment';
            TableRelation = Customer."No." WHERE("Is Head Establishment" = CONST(true));

            trigger OnValidate()
            var
                Customer_LT: Record Customer;
                CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
                CustomerMustNotBeHeadEstablishmentErr: Label 'Customer %1 is head establishment for %2 and must not be get a head establishment.', Comment = '%1, %2';
            begin
                if "Head Establishment" <> '' then begin
                    Customer_LT.Reset();
                    Customer_LT.SetRange("Head Establishment", "No.");
                    if not Customer_LT.IsEmpty() then begin
                        Customer_LT.FindFirst();
                        Error(CustomerMustNotBeHeadEstablishmentErr, "No.", Customer_LT."No.");
                    end;
                end;

                // KS BEDAV SF 14.03.16 Struktur...
                CustomerStructureMgt_LC.SetDCAddress(Rec);

                Customer_LT.Get("Head Establishment");
                if Customer_LT."Is Organization Unit" and (Customer_LT."Organization Unit No." <> '') then
                    Validate("Organization Unit No.", Customer_LT."Organization Unit No.");
                // ...KS BEDAV SF 14.03.16 Struktur
            end;
        }
        field(5079367; "Branch No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Branch No.';
        }
        field(5079368; "Get Invoice from"; Integer)
        {

            CalcFormula = Count (Customer WHERE("Bill-to Customer No." = FIELD("No.")));
            Caption = 'Get Invoice from';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079369; "No. of Ship-To-Addresses"; Integer)
        {

            CalcFormula = Count ("Ship-to Address" WHERE("Customer No." = FIELD("No.")));
            Caption = 'Nos. Shipp-To-Addresses';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079370; "Def. Ship-To-Address"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Ship-To-Address';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("No."));
        }
        field(5079371; "Def. Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Condition';
            TableRelation = "Supplier Condition".Code WHERE(Type = CONST(Customer),
                                                             "Source No." = FIELD("No."));
        }
        field(5079373; "Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(5079374; "No. of  Branches"; Integer)
        {

            CalcFormula = Count (Customer WHERE("Head Establishment" = FIELD("No.")));
            Caption = 'Nos.of Branches';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079377; Ring; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ring';
            TableRelation = Ring;
        }
        field(5079378; "Customer Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Group';
            TableRelation = "Customer Group";
        }
        field(5079379; "Customer Group Description"; Text[50])
        {

            CalcFormula = Lookup ("Customer Group".Description WHERE(Code = FIELD("Customer Group")));
            Caption = 'Customer Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079380; "Payment Terms Description"; Text[50])
        {

            CalcFormula = Lookup ("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079381; "Payment Method Description"; Text[50])
        {

            CalcFormula = Lookup ("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079382; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup ("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079383; "Transfer Cust. Location Descr."; Text[50])
        {

            CalcFormula = Lookup (Location.Name WHERE(Code = FIELD("Transfer Cust. Location Code")));
            Caption = 'Transfer Cust. Location Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079384; "Shipment Method Description"; Text[50])
        {

            CalcFormula = Lookup ("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079385; "Sales Person Name"; Text[50])
        {

            CalcFormula = Lookup ("Salesperson/Purchaser".Name WHERE(Code = FIELD("Salesperson Code")));
            Caption = 'Sales Person Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079389; "Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            Description = 'FN WHS';
        }
        field(5079459; "No. of Customer GLN"; Integer)
        {

            CalcFormula = Count ("GLN Participants" WHERE("Source Type" = FILTER(Customer),
                                                          "Source No." = FIELD("No.")));
            Caption = 'No. of Customer GLN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079460; "Per Order one Whs.Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN LT 27.04.15';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'FN EDI';
            TableRelation = "EDI Partner";
        }
        field(5407701; "Customer Block Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            Description = 'FN FD 26.01.17';
            TableRelation = "Customer Block Reason";
        }
        field(5407702; "Customer Block Reason Descript"; Text[50])
        {

            CalcFormula = Lookup ("Customer Block Reason".Description WHERE(Code = FIELD("Customer Block Reason Code")));
            Caption = 'Customer Block Reason Description';
            Description = 'FN FD 26.01.17';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
