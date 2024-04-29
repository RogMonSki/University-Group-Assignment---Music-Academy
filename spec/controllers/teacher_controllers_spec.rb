# spec/controllers/teachers_controller_spec.rb
require 'rails_helper'

RSpec.describe TeachersController, type: :controller do
  render_views  # This is needed to render the views in the response body for controller tests.

  let(:non_teacher_user) { create(:user, role: :student) }

  let(:teacher) { create(:user, role: :teacher) }
  let(:student) { create(:user, role: :student, full_name: "Student Full Name 1") }
  let(:instrument) { create(:instrument, name: "Flute") }  # Assume you have a factory for instruments
  
  before do
    sign_in teacher
    @task = create(:task, teacher: teacher, student: student, name: "Practice scales and arpeggios", description: "Practice the C major scale and arpeggio patterns for 30 minutes.", instrument: instrument, reward_xp: 30)
  end

  describe "GET #index" do
    it "renders the index template" do
      get :index
      expect(response).to have_http_status(:ok)
      expect(response).to render_template(:index)
    end
    
    it "student's full name in the response" do
      get :index
      # Ensure that the full name matches what is actually rendered in the view
      expect(response.body).to include(CGI.escapeHTML("Student Full Name 1"))
    end

    it "includes task details in the response" do
      get :index
      expect(response.body).to include(@task.name)
      expect(response.body).to include(@task.description)
      expect(response.body).to include(@task.instrument.name)
      expect(response.body).to include(@task.reward_xp.to_s)
    end

    context "when not logged in as a teacher" do
      it "redirects to the login page with an unauthorized access message" do
        sign_in non_teacher_user
        get :index
        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to match(/You are not authorized to access this page./)
      end
    end
  
    
  end
end

