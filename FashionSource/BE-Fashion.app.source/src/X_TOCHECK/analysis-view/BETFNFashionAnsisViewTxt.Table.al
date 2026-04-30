/// <summary>
/// [analysis-view]
/// Modules: 
/// </summary>
table 5079341 "BET FN Fashion Ansis View Txt"
{
    Caption = 'Item Analysis View Text';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Analy View Ent" = r,
                      tabledata "Field" = r;

    fields
    {
        field(2; "Item Analysis View Code"; Code[40])
        {
            Caption = 'Item Analysis View Code';
            NotBlank = true;

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if not ItemAnalysisViewEntry_GT.IsEmpty() then
                    Error(PostingsExistErr);
            end;
        }
        field(3; "Value Entry Fieldnumber"; Integer)
        {
            Caption = 'Value Entry Fieldnumber';
            TableRelation = Field."No." where(TableNo = const(5802),
                                               Type = const(Decimal),
                                               Class = const(Normal));

            trigger OnLookup()
            begin
                Field_GT.SetRange(TableNo, 5802);
                Field_GT.SetRange(Class, Field_GT.Class::Normal);
                Field_GT.SetRange(Type, Field_GT.Type::Decimal);
#pragma warning disable PC0017
#pragma warning disable LC0039
                if Page.RunModal(Page::"BET FN Assigned Washing Labels", Field_GT) = Action::LookupOK then
#pragma warning restore PC0017
#pragma warning restore LC0039
                    "Value Entry Fieldnumber" := Field_GT."No.";
            end;

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if not ItemAnalysisViewEntry_GT.IsEmpty() then
                    Error(PostingsExistErr);
            end;
        }
        field(4; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Item Ledger Entry Type';

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if not ItemAnalysisViewEntry_GT.IsEmpty() then
                    Error(PostingsExistErr);
            end;
        }
        field(5; Amount; Decimal)
        {

            CalcFormula = sum("BET FN Fashion Analy View Ent".Amount where("Item Entry Type" = field("Item Analysis View Code"),
                                                                          "Posting Date" = field(TabDatefilter),
                                                                          "Dimension 1 Value Code" = field("Dimension 1 Value Filter"),
                                                                          "Dimension 2 Value Code" = field("Dimension 2 Value Filter"),
                                                                          "Dimension 3 Value Code" = field("Dimension 3 Value Filter"),
                                                                          "Dimension 4 Value Code" = field("Dimension 4 Value Filter"),
                                                                          "Analysis View Code" = field("Analysis View Filter")));
            Caption = 'Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; TabDatefilter; Date)
        {

            Caption = 'TabDatefilter';
            FieldClass = FlowFilter;
        }
        field(10; "Dimension 1 Value Filter"; Code[20])
        {

            Caption = 'Dimension 1 Value Filter';
            FieldClass = FlowFilter;
        }
        field(11; "Dimension 2 Value Filter"; Code[20])
        {

            Caption = 'Dimension 2 Value Filter';
            FieldClass = FlowFilter;
        }
        field(12; "Dimension 3 Value Filter"; Code[20])
        {

            Caption = 'Dimension 3 Value Filter';
            FieldClass = FlowFilter;
        }
        field(13; "Dimension 4 Value Filter"; Code[20])
        {

            Caption = 'Dimension 4 Value Filter';
            FieldClass = FlowFilter;
        }
        field(14; "Analysis View Filter"; Code[20])
        {

            Caption = 'Analysis View Filter';
            FieldClass = FlowFilter;
        }
        field(15; Vorjahresvergleichswert; Boolean)
        {
            Caption = 'Compare Last Year Value';

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if not ItemAnalysisViewEntry_GT.IsEmpty() then
                    Error(PostingsExistErr);
            end;
        }
    }

    keys
    {
        key(Key1; "Item Analysis View Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        ItemAnalysisViewEntry_GT: Record "BET FN Fashion Analy View Ent";
        Field_GT: Record "Field";
        PostingsExistErr: Label 'There are Postings. You can not change this entry.';
}

