page 50221 "CEco-Participation Card"
{
    PageType = Card;
    SourceTable = "Clause Eco-Participation";
    Caption = 'Eco-Participation Clause', comment = 'FRA="Fiche Clause Eco-participation"';
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Type Eco Participation"; Rec."Type Eco Participation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Eco-participation Type field.', Comment = 'FRA="Type éco-participation"';
                }
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Eco-participation Code field.', Comment = 'FRA="Code éco-participation"';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = 'FRA="Description"';
                }
                field("Description Line Document"; Rec."Description Line Document")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line Description field.', Comment = 'FRA="Description de ligne de document"';
                }
            }
        }
    }
}
