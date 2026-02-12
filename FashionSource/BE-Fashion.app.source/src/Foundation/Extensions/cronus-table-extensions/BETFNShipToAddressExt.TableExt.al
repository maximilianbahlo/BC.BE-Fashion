/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232677 "BET FN Ship To Address Ext" extends "Ship-to Address"
{
    // [customer-structure]
    // 

    fields
    {
        #region [customer-structure]
        field(5079200; "BET FN Distribution Center"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Center';
            ToolTip = 'Specifies the Distribution Center.';
            trigger OnValidate()
            var
                DestinationCustomer_LT: Record Customer;
                CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                TestField("BET FN Src Shp To Addr Cust No", '');
                TestField("BET FN Source Ship To Code", '');
                Modify();

                if "BET FN Distribution Center" then begin
                    //2. Ebene
                    DestinationCustomer_LT.Reset();
                    DestinationCustomer_LT.SetRange("BET FN Head Establishment No", "Customer No.");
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
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5079201; "BET FN Src Shp To Addr Cust No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to-Addr. Cust. No.';
            TableRelation = "Ship-to Address"."Customer No.";
            ToolTip = 'Specifies the Source Ship-to-Address Customer No.';
        }
        field(5079202; "BET FN Source Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No."));
            ToolTip = 'Specifies the Source Ship-to Code.';
        }
        #endregion [customer-structure]
    }
}
