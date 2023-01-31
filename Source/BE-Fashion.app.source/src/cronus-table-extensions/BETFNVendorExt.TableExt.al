/// <summary>
/// [cronus-table-extensions]
/// Modules: [vendor-type] [edi] [consignment]
/// </summary>
tableextension 5232704 "BET FN Vendor Ext" extends Vendor
{
    // Fashion ,KBS,,SM,TB
    // 
    // USC 16.10.2015 - Anpassungen an neues Farbdatenmodell.
    // USC 06.11.2015 - neues Feld "Purchase only allowed Variants".
    // FD  17.12.2015 - neues Feld "Sanction Template No." aus Sanktionsverwaltung (SM).
    // 
    // FD  09.03.2017 - #867 neue Felder für Strukturierung der Kreditoren nach (Lieferant, Agentur und Werk).
    //                - 5407704..5407709
    //                - Kennzeichnung Warenlieferant.
    // MTH 25.07.2018 - KBS Feld 5407830 "Prod. Component Location Code".
    // KWE 15.08.2019 - OnDelete() in COD5407810 ausgelagert.
    // CLI 06.09.2019 - #1342 Funktionsaufruf in Country/Region Code - OnValidate angepasst.
    // SKe 01.09.2021 - #14891 refactoring vendor type.

    fields
    {
        field(5079200; "BET FN Minimum Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Min. Order Quantity';
        }
        field(5079201; "BET FN Unified Vend Colour Lt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Unified Vendor Colour List';

            trigger OnValidate()
            begin
                // BEDAV USC 16.10.15..
                if "BET FN Unified Vend Colour Lt" then
                    "BET FN Use Vendor Colours" := true;
                // ..BEDAV USC 16.10.15
            end;
        }
        field(5079202; "BET FN Def Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Condition';
            TableRelation = "BET FN Supplier Condition".Code WHERE(Type = CONST(Vendor),
                                                             "Source No." = FIELD("No."));
        }
        field(5079203; "BET FN Payment Terms Desc"; Text[100])
        {
            CalcFormula = Lookup("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079204; "BET FN Payment Method Desc"; Text[100])
        {
            CalcFormula = Lookup("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "BET FN Shipping Agent Name"; Text[50])
        {
            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079206; "BET FN Shipment Method Desc"; Text[100])
        {
            CalcFormula = Lookup("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079220; "BET FN Use Vendor Colours"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Vendor Colours';
        }
        field(5079221; "BET FN Purch Only Allowd Vrnts"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase only allowed Variants';
        }
        field(5079440; "BET FN Item Validity D Calcu"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Validity Date Calculation';

            trigger OnValidate()
            var
                HasToReferToThePastErr: Label '%1 has to refer to past.', Comment = '%1';
            begin
                if Format("BET FN Item Validity D Calcu") <> '' then
                    if WorkDate() < CalcDate("BET FN Item Validity D Calcu", WorkDate()) then
                        Error(HasToReferToThePastErr, FieldCaption("BET FN Item Validity D Calcu"));
            end;
        }
        field(5079446; "BET FN No Of Vendor GLN"; Integer)
        {

            CalcFormula = Count("BET FN GLN Participants" WHERE("Source Type" = CONST(Vendor),
                                                          "Source No." = FIELD("No.")));
            Caption = 'No. of Vendor GLN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079452; "BET FN Sanction Template No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sanction Template No.';
            TableRelation = "BET FN Sanction Template Hdr";
            ObsoleteState = Pending;
            ObsoleteReason = '#18560 Pending removal - field will be replaced by new field BET FN Deficiency Tmplt No';
            ObsoleteTag = '20.2';
        }
        #region [edi]
        field(5407700; "BET FN EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407701; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
            begin
                ConsignmentMgt_LC.UpateItemsAssignedConsignment(Rec, true);    // Fashion [edi] BEDAV CZ 12.02.16
                if ("BET FN Retail Consignment Type" <> Enum::"BET FN Retail Consignment Type"::" ") then
                    TestField("BET FN EDI Partner Code");
            end;
        }
        #endregion [edi]
        #region [edi]
        field(5407702; "BET FN Retail Consgt Net Marg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Retail Consignment Net Margin';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
            ObsoleteState = Pending;
            ObsoleteReason = '#22038 Pending removal - field will be replaced with table "BET FN Vendor Consgt Condition"';
            ObsoleteTag = '21.1';

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
            begin
                // Fashion [edi]...
                // BEDAV CZ 12.02.16
                if "BET FN Retail Consgt Net Marg" > 0 then
                    ConsignmentMgt_LC.CheckVendorConsignmentVendor("No.", true);
                // ...Fashion [edi]
            end;
        }
        field(5407703; "BET FN Procs POS Ret Sale Per"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process POS Return Sale per';
            OptionCaption = ' ,Purchase Order,Purchase Ret. Order';
            OptionMembers = " ","Purchase Order","Purchase Ret. Order";
            ObsoleteState = Pending;
            ObsoleteReason = '#22038 Pending removal - field will be replaced with table "BET FN Vendor Consgt Condition"';
            ObsoleteTag = '21.1';

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
            begin
                // Fashion [edi] BEDAV CZ 12.02.16
                ConsignmentMgt_LC.CheckVendorConsignmentVendor("No.", true);
            end;
        }
        #endregion [edi]
        field(5407704; "BET FN Vendor Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Type';
            OptionCaption = 'Vendor,Agency,Factory';
            OptionMembers = Vendor,Agency,Factory;

            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendor-type] Check if change of vendor type is allowed.
                BETFNVendorTypeMgt.CheckIfChangeOfVendorTypeIsAllowed(Rec, xRec);
            end;
        }
        field(5407705; "BET FN No Of Factories Assgd"; Integer)
        {
            CalcFormula = Count("BET FN Factories Assigned" WHERE("Vendor No." = FIELD("No.")));
            Caption = 'No. of Factories assigned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407706; "BET FN No Of Agencies Assigned"; Integer)
        {
            CalcFormula = Count("BET FN Agencies Assigned" WHERE("Vendor No." = FIELD("No.")));
            Caption = 'No. of Agencies assigned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407707; "BET FN Factory Certified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Certified';

            trigger OnValidate()
            var
                BETFNVendorTypeMgt: Codeunit "BET FN Vendor Type Mgt";
            begin
                // [vendor-type] Set "Factory Certified" on assigned factories.
                BETFNVendorTypeMgt.SetFactoryCertified(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5407708; "BET FN Certification No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Certification No.';
        }
        field(5407709; "BET FN Supplier Of Goods"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier of Goods';
        }
        #region FN KBS
        field(5407830; "BET FN Prodctn Comp Loc Code"; Code[10])
        {
            Caption = 'Prod. Component Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        #endregion FN KBS
        #region deficiency
        field(5594090; "BET FN Deficiency Tmplt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Deficiency Template No.';
            TableRelation = "BET FN Deficiency Tmplt Header";
        }
        #endregion deficiency
    }
}
