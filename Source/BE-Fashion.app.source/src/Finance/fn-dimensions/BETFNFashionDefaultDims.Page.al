/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079361 "BET FN Fashion Default Dims"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Default Dimensions';
    PageType = List;
    SourceTable = "BET FN Fashion Default Dim";
    AdditionalSearchTerms = 'Fashion Default Properties';
    DataCaptionFields = "Table Name", "No.";
    Extensible = true;


    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Table ID"; Rec."Table ID")
                {
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    Visible = false;
                }
                field("Dimension Code"; Rec."Dimension Code")
                {
                }
                field("Dimension Name"; Rec."Dimension Name")
                {
                }

                field("Value Posting"; Rec."Value Posting")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35395 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '25.2';

                }
                field("Dimension Value Code"; Rec."Dimension Value Code")
                {
                }
                field("Table Name"; Rec."Table Name")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

