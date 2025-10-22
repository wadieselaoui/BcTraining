page 50205 "EcoParticipation Families List"
{
    Caption = 'Eco-participation families', Comment = 'FRA="Familles éco-participation"';
    PageType = List;
    SourceTable = "EcoParticipation Families";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Eco Tax Type"; Rec."Eco Tax Type")
                {
                    ApplicationArea = All;
                }
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ViewCard)
            {
                Caption = 'Edit Family', Comment = 'FRA="Modifier famille"';
                ApplicationArea = All;
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "EcoParticipation Families Card";
                RunPageMode = Edit;
            }
        }
    }
}
