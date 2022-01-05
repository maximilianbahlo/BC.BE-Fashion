/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407851 "BET FN Customer Ext" extends Customer
{

    // Fashion [edi], [customer-structure], WHS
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

    fields
    {
        field(5079243; "BET FN Only One Shpt Allowd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
        }
        field(5079245; "BET FN Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("BET FN Transfer Customer") then begin
                    if not "BET FN Transfer Customer" then
                        Validate("BET FN Transfer Cust Loc Code", '');
                end;
            end;
        }
        field(5079246; "BET FN Transfer Cust Loc Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("BET FN Transfer Cust Loc Code") then
                    Validate("BET FN Transfer Customer", "BET FN Transfer Cust Loc Code" <> '');
            end;
        }
        #region [customer-structure]
        field(5079247; "BET FN Is Head Establishment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Head Establishment';

            trigger OnValidate()
            var
                ShipToAddress_LT: Record "Ship-to Address";
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                // [customer-structure] BEDAV SF 14.03.16 Struktur
                if "BET FN Is Head Establishment" then begin
                    if "BET FN Head Establishment No" = '' then
                        "BET FN Head Establishment No" := "No."
                    else
                        TestField("BET FN Head Establishment No", "No.");
                end;

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);

                if ("BET FN Head Establishment No" <> "No.")
                   and (xRec."BET FN Head Establishment No" <> Rec."BET FN Head Establishment No")
                then begin
                    ShipToAddress_LT.Reset();
                    ShipToAddress_LT.SetRange("Customer No.", "BET FN Head Establishment No");
                    ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
                    if not ShipToAddress_LT.IsEmpty() then
                        CustomerStructureMgt_LC.SetDCAddress(Rec);
                end;
            end;
        }
        field(5079248; "BET FN Is Organization Unit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Organization Unit';

            trigger OnValidate()
            var
                ShipToAddress_LT: Record "Ship-to Address";
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                // [customer-structure] BEDAV SF 14.03.16 Struktur
                if "BET FN Is Organization Unit" then begin
                    if "BET FN Organization Unit No" = '' then
                        "BET FN Organization Unit No" := "No."
                    else
                        TestField("BET FN Organization Unit No", "No.");
                end;
                TestField("BET FN Head Establishment No");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);

                if ("BET FN Organization Unit No" <> "No.")
                   and (xRec."BET FN Organization Unit No" <> Rec."BET FN Organization Unit No")
                then begin
                    ShipToAddress_LT.Reset();
                    ShipToAddress_LT.SetRange("Customer No.", "BET FN Organization Unit No");
                    ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
                    if not ShipToAddress_LT.IsEmpty() then
                        CustomerStructureMgt_LC.SetDCAddress(Rec);
                end;
            end;
        }
        field(5079249; "BET FN Is Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Customer';

            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                // [customer-structure] BEDAV SF 14.03.16 Struktur
                TestField("BET FN Head Establishment No");
                TestField("BET FN Organization Unit No");

                CustomerStructureMgt_LC.SetCustomerStructureSorting(Rec);
            end;
        }
        field(5079250; "BET FN Organization Unit No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Organization Unit No.';
            TableRelation = Customer."No." WHERE("BET FN Is Organization Unit" = CONST(true));

            trigger OnValidate()
            var
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                // [customer-structure] BEDAV SF 14.03.16 Struktur
                CustomerStructureMgt_LC.SetDCAddress(Rec);

                // prüfen ob IsKunde gleich gesetzt werden kann
                if ("BET FN Organization Unit No" <> "No.") and
                   ("BET FN Head Establishment No" <> "No.") and
                   ("BET FN Organization Unit No" <> '') and
                   ("BET FN Head Establishment No" <> '')
                then
                    Validate("BET FN Is Customer", true);
            end;
        }
        field(5079251; "BET FN Division No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division No.';
        }
        field(5079252; "BET FN Customer Struc Sortg"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Structure Sorting';
            InitValue = 90;
        }
        #endregion [customer-structure]
        #region [document-sending]
        field(5079259; "BET FN Type Of Send Cr Memo"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Cr. Memo Sending Type';
            TableRelation = "BET FN Type Of Send Document" WHERE(Type = CONST("Sales Cr.Memo"));

            trigger OnValidate()
            var
                TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
                EDIPartner_LT: Record "BET FN EDI Partner";
            begin
                if "BET FN Type Of Send Cr Memo" <> '' then begin
                    TypeofSendDocument_LT.Get("BET FN Type Of Send Cr Memo");
                    case TypeofSendDocument_LT.Type of
                        TypeofSendDocument_LT.Type::"Sales Cr.Memo":
                            begin
                                //BEDAV LT 21.06.16 Bedingung
                                if TypeofSendDocument_LT.EDI then begin
                                    TestField("BET FN EDI Partner Code");
                                    EDIPartner_LT.Get("BET FN EDI Partner Code");
                                    // vll. Testfield auf Out Invoic?
                                end;
                            end;
                    end;
                end;
            end;
        }
        field(5079260; "BET FN Type Of Send Invoice"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Invoice Sending Type';
            TableRelation = "BET FN Type Of Send Document" WHERE(Type = CONST("Sales Invoice"));

            trigger OnValidate()
            var
                TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
                EDIPartner_LT: Record "BET FN EDI Partner";
            begin
                if "BET FN Type Of Send Invoice" <> '' then begin
                    TypeofSendDocument_LT.Get("BET FN Type Of Send Invoice");
                    case TypeofSendDocument_LT.Type of
                        TypeofSendDocument_LT.Type::"Sales Invoice":
                            begin
                                //BEDAV LT 21.06.16 Bedingung
                                if TypeofSendDocument_LT.EDI then begin
                                    TestField("BET FN EDI Partner Code");
                                    EDIPartner_LT.Get("BET FN EDI Partner Code");
                                    // vll. Testfield auf Out Invoic?
                                end;
                            end;
                    end;
                end;
            end;
        }
        #endregion [document-sending]
        field(5079261; "BET FN Package List"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Package List';
            OptionCaption = ' ,Label,Document,Label and Document';
            OptionMembers = " ",Label,Document,"Label and Document";
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(5079364; "BET FN Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner,Diverse';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner",Diverse;
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        #region [customer-structure]
        field(5079366; "BET FN Head Establishment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Head Establishment No.';
            TableRelation = Customer."No." WHERE("BET FN Is Head Establishment" = CONST(true));

            trigger OnValidate()
            var
                Customer_LT: Record Customer;
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                CustomerMustNotBeHeadEstablishmentErr: Label 'Customer %1 is head establishment for %2 and must not be get a head establishment.', Comment = '%1, %2';
            begin
                if "BET FN Head Establishment No" <> '' then begin
                    Customer_LT.Reset();
                    Customer_LT.SetRange("BET FN Head Establishment No", "No.");
                    if not Customer_LT.IsEmpty() then begin
                        Customer_LT.FindFirst();
                        Error(CustomerMustNotBeHeadEstablishmentErr, "No.", Customer_LT."No.");
                    end;
                end;

                // KS BEDAV SF 14.03.16 Struktur...
                CustomerStructureMgt_LC.SetDCAddress(Rec);

                Customer_LT.Get("BET FN Head Establishment No");
                if Customer_LT."BET FN Is Organization Unit" and (Customer_LT."BET FN Organization Unit No" <> '') then
                    Validate("BET FN Organization Unit No", Customer_LT."BET FN Organization Unit No");
                // ...KS BEDAV SF 14.03.16 Struktur
            end;
        }
        #endregion [customer-structure]
        field(5079367; "BET FN Branch No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Branch No.';
        }
        field(5079368; "BET FN Get Invoice From"; Integer)
        {

            CalcFormula = Count(Customer WHERE("Bill-to Customer No." = FIELD("No.")));
            Caption = 'Get Invoice from';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079369; "BET FN No Of Ship To Addresses"; Integer)
        {

            CalcFormula = Count("Ship-to Address" WHERE("Customer No." = FIELD("No.")));
            Caption = 'Nos. Shipp-To-Addresses';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079370; "BET FN Def Ship To Address"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Ship-To-Address';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("No."));
        }
        field(5079371; "BET FN Def Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Condition';
            TableRelation = "BET FN Supplier Condition".Code WHERE(Type = CONST(Customer),
                                                             "Source No." = FIELD("No."));
        }
        field(5079373; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(5079374; "BET FN No Of Branches"; Integer)
        {

            CalcFormula = Count(Customer WHERE("BET FN Head Establishment No" = FIELD("No.")));
            Caption = 'Nos.of Branches';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079377; "BET FN Ring"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ring';
            TableRelation = "BET FN Ring";
        }
        field(5079378; "BET FN Customer Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Group';
            TableRelation = "BET FN Customer Group";
        }
        field(5079379; "BET FN Customer Group Desc"; Text[50])
        {

            CalcFormula = Lookup("BET FN Customer Group".Description WHERE(Code = FIELD("BET FN Customer Group")));
            Caption = 'Customer Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079380; "BET FN Payment Terms Desc"; Text[100])
        {

            CalcFormula = Lookup("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079381; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079382; "BET FN Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079383; "BET FN Transfer Cust Loc Desc"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("BET FN Transfer Cust Loc Code")));
            Caption = 'Transfer Cust. Location Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079384; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079385; "BET FN Sales Person Name"; Text[50])
        {

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Salesperson Code")));
            Caption = 'Sales Person Name';
            Editable = false;
            FieldClass = FlowField;
        }
        #region [edi]
        field(5079459; "BET FN No Of Customer GLN"; Integer)
        {

            CalcFormula = Count("BET FN GLN Participants" WHERE("Source Type" = FILTER(Customer),
                                                          "Source No." = FIELD("No.")));
            Caption = 'No. of Customer GLN';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion [edi]
        field(5079460; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
        }
        #region [combine-documents]
        field(5079470; "BET FN Next Combine Doc. Date"; Date)
        {
            Caption = 'Next Combine Documents Date';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = min("BET FN Combine Documents Plan."."Next Execution Date" where("Customer No." = field("No.")));
        }
        #endregion [combine-documents]
        #region [edi]
        field(5407700; "BET FN EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'FN EDI';
            TableRelation = "BET FN EDI Partner";
        }
        #endregion [edi]
        #region [customer-block]
        field(5407701; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(5407702; "BET FN Customer Block Rsn Desc"; Text[50])
        {
            CalcFormula = Lookup("BET FN Customer Block Reason".Description WHERE(Code = FIELD("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion [customer-block]
        #region [value-added-service]
        field(5594070; "BET FN Value Added ServGr. Cod"; Code[20])
        {
            Caption = 'Value Added Service Group Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Value Added Serv. Group";
        }
        #endregion [value-added-service]
    }

    keys
    {

        key("BET FN Key21"; "BET FN Head Establishment No", "BET FN Branch No")
        {
        }
        key("BET FN Key22"; "BET FN Head Establishment No", "BET FN Organization Unit No", "BET FN Customer Struc Sortg", "BET FN Branch No")
        {
        }
    }
}
