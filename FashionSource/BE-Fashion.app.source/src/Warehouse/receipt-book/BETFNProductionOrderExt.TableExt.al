/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
tableextension 5079207 "BET FN Production Order Ext" extends "Production Order"
{
    fields
    {
        field(5138661; "BET FN Remaining Quantity Base"; Decimal)
        {

            CalcFormula = sum("Prod. Order Line"."Remaining Qty. (Base)" where(Status = field(Status),
                                                                                "Prod. Order No." = field("No.")));
            Caption = 'Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138662; "BET FN Finished Quantity Base"; Decimal)
        {

            CalcFormula = sum("Prod. Order Line"."Finished Qty. (Base)" where(Status = field(Status),
                                                                               "Prod. Order No." = field("No.")));
            Caption = 'Finished Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138663; "BET FN Split"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Splitted';
        }
        field(5138664; "BET FN Source No Fashion"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Fashion';

            trigger OnValidate()
            var
                BETFNProductionOrderFunctions: Codeunit "BET FN Production Order Funct";
            begin
                BETFNProductionOrderFunctions.ValidateSourceNoFashion(Rec, xRec);
            end;
        }
        field(5138665; "BET FN Ingredients Completed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredients completed';
        }
    }
}
