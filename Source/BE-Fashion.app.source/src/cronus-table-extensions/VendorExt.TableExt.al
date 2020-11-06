/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232704 "Vendor Ext" extends Vendor
{
    // Fashion EDI,KBS,KONSI,SM,TB
    // 
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 06.11.15 neues Feld "Purchase only allowed Variants"
    // BEDAV FD  17.12.15 neues Feld "Sanction Template No." aus Sanktionsverwaltung (SM)
    // 
    // beterna FD 09.03.17  - #867 neue Felder für Strukturierung der Kreditoren nach (Lieferant, Agentur und Werk)
    //                        5407704..5407709
    //                      - Kennzeichnung Warenlieferant
    // beterna MTH 25.07.18 KBS Feld 5407830 "Prod. Component Location Code"
    // beterna KWE 15.08.2019 - OnDelete() in COD5407810 ausgelagert
    // beterna CLI 06.09.19 #1342 Funktionsaufruf in Country/Region Code - OnValidate angepasst

    fields
    {
        field(5079200; "Min. Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Min. Order Quantity';
            Description = 'FN';
        }
        field(5079201; "Unified Vendor Colour List"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Unified Vendor Colour List';
            Description = 'FN';

            trigger OnValidate()
            begin
                // BEDAV USC 16.10.15..
                if "Unified Vendor Colour List" then
                    "Use Vendor Colours" := true;
                // ..BEDAV USC 16.10.15
            end;
        }
        field(5079202; "Def. Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Condition';
            Description = 'FN';
            TableRelation = "Supplier Condition".Code WHERE(Type = CONST(Vendor),
                                                             "Source No." = FIELD("No."));
        }
        field(5079203; "Payment Terms Description"; Text[50])
        {

            CalcFormula = Lookup ("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079204; "Payment Method Description"; Text[50])
        {

            CalcFormula = Lookup ("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup ("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079206; "Shipment Method Description"; Text[50])
        {

            CalcFormula = Lookup ("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079220; "Use Vendor Colours"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Vendor Colours';
            Description = 'FN USC 16.10.15';
        }
        field(5079221; "Purchase only allowed Variants"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase only allowed Variants';
            Description = 'FN USC 06.11.15';
        }
        field(5079440; "Item Validity Date Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Validity Date Calculation';
            Description = 'FN';

            trigger OnValidate()
            var
                HasToReferToThePastErr: Label '%1 has to refer to past.', Comment = '%1';
            begin
                if Format("Item Validity Date Calculation") <> '' then
                    if WorkDate() < CalcDate("Item Validity Date Calculation", WorkDate()) then
                        Error(HasToReferToThePastErr, FieldCaption("Item Validity Date Calculation"));
            end;
        }
        field(5079446; "No. of Vendor GLN"; Integer)
        {

            CalcFormula = Count ("GLN Participants" WHERE("Source Type" = CONST(Vendor),
                                                          "Source No." = FIELD("No.")));
            Caption = 'No. of Vendor GLN';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079452; "Sanction Template No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sanction Template No.';
            Description = 'FN SM FD 17.12.15';
            TableRelation = "Sanction Template Header";
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'FN EDI CZ 12.02.16';
            TableRelation = "EDI Partner";
        }
        field(5407701; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN EDI CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
            begin
                ConsignmentMgt_LC.UpateItemsAssignedConsignment(Rec, true);    // Fashion EDI BEDAV CZ 12.02.16
            end;
        }
        field(5407702; "Retail Consigment Net Margin"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Retail Consigment Net Margin';
            DecimalPlaces = 0 : 5;
            Description = 'FN EDI CZ 12.02.16';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
            begin
                // Fashion EDI...
                // BEDAV CZ 12.02.16
                if "Retail Consigment Net Margin" > 0 then
                    ConsignmentMgt_LC.CheckVendorConsignmentVendor("No.", true);
                // ...Fashion EDI
            end;
        }
        field(5407703; "Process POS Return Sale per"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process POS Return Sale per';
            Description = 'FN EDI CZ 12.02.16';
            OptionCaption = ' ,Purchase Order,Purchase Ret. Order';
            OptionMembers = " ","Purchase Order","Purchase Ret. Order";

            trigger OnValidate()
            var
                ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
            begin
                // Fashion EDI BEDAV CZ 12.02.16
                ConsignmentMgt_LC.CheckVendorConsignmentVendor("No.", true);
            end;
        }
        field(5407704; "Vendor Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Type';
            Description = 'FN FD 09.03.17';
            OptionCaption = 'Vendor,Agency,Factory';
            OptionMembers = Vendor,Agency,Factory;
        }
        field(5407705; "No. of Factories Assigned"; Integer)
        {

            CalcFormula = Count ("Factories Assigned" WHERE("Vendor No." = FIELD("No.")));
            Caption = 'No. of Factories assigned';
            Description = 'FN FD 09.03.17';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407706; "No. of Agencies Assigned"; Integer)
        {

            CalcFormula = Count ("Agencies Assigned" WHERE("Vendor No." = FIELD("No.")));
            Caption = 'No. of Agencies assigned';
            Description = 'FN FD 09.03.17';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407707; "Factory Certified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Certified';
            Description = 'FN FD 09.03.17';
        }
        field(5407708; "Certification No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Certification No.';
            Description = 'FN FD 09.03.17';
        }
        field(5407709; "Supplier of Goods"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier of Goods';
            Description = 'FN FD 09.03.17';
        }
        field(5407830; "Prod. Component Location Code"; Code[10])
        {

            Caption = 'Prod. Component Location Code';
            DataClassification = CustomerContent;
            Description = 'FN KBS - beterna MTH 25.07.18';
            TableRelation = Location;
        }
    }
}
