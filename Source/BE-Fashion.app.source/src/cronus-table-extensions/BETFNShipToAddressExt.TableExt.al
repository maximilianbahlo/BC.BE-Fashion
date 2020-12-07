/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232677 "BET FN Ship To Address Ext" extends "Ship-to Address"
{
    // Fashion KS
    // 
    // BEDAV SF 16.02.16 Vorm löschen prüfen, ob in Verwendung
    // BEDAV SF 14.03.16 new field 5079200 .. 5079202 Struktur
    // BEDAV BL 25.05.2016 FlowField "No. of GLN" angepasst
    // BEDAV BL 27.05.2016 "EDI alternative Consignee" gelöscht
    // beterna KWE 22.08.2019 - OnDelete(), OnRename(), OnModify(), OnInsert() in COD5407644 ausgelagert

    fields
    {
        field(5079200; "BET FN Distribution Center"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Center';
            Description = 'FN KS BEDAV SF 14.03.16';

            trigger OnValidate()
            var
                DestinationCustomer_LT: Record Customer;
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
                // Fashion BEDAV SF 14.03.16 Struktur ..
                TestField("BET FN Src Shp To Addr Cust No", '');
                TestField("BET FN Source Ship To Code", '');
                Modify();

                if "BET FN Distribution Center" then begin
                    //2. Ebene
                    DestinationCustomer_LT.Reset();
                    DestinationCustomer_LT.SetRange("BET FN Head Establishment", "Customer No.");
                    if DestinationCustomer_LT.FindSet() then
                        repeat
                            if DestinationCustomer_LT."No." <> "Customer No." then
                                CustomerStructureMgt_LC.SetDCAddress(DestinationCustomer_LT);
                        until DestinationCustomer_LT.Next() = 0;

                    //3. Ebene
                    DestinationCustomer_LT.Reset();
                    DestinationCustomer_LT.SetRange("BET FN Organization Unit No", "Customer No.");
                    if DestinationCustomer_LT.FindSet() then
                        repeat
                            if DestinationCustomer_LT."No." <> "Customer No." then
                                CustomerStructureMgt_LC.SetDCAddress(DestinationCustomer_LT);
                        until DestinationCustomer_LT.Next() = 0;
                end else
                    CustomerStructureMgt_LC.DeleteDCAddress(Rec);
            end;
        }
        field(5079201; "BET FN Src Shp To Addr Cust No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to-Addr. Cust. No.';
            Description = 'FN KS BEDAV SF 14.03.16';
            TableRelation = "Ship-to Address"."Customer No.";
        }
        field(5079202; "BET FN Source Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to Code';
            Description = 'FN KS BEDAV SF 14.03.16';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("Customer No."));
        }
        field(5079441; "BET FN No Of GLN"; Integer)
        {

            CalcFormula = Count("BET FN GLN Participants" WHERE("Source Type" = CONST("Ship-to Address"),
                                                          "Source No." = FIELD("Customer No."),
                                                          "Source No. 2" = FIELD(Code)));
            Caption = 'No. of GLN';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
