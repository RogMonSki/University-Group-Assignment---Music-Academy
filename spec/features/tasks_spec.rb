require 'rails_helper'

RSpec.feature 'Tasks management', type: :feature, js: true do
    let(:teacher) { FactoryBot.create(:user, role: :teacher) }
    let(:student) { FactoryBot.create(:user, role: :student, full_name: 'student 1 test') }
  
    before do
      login_as(teacher, scope: :user)
    end
  
    scenario 'Teacher adds a new task', js: true do
        visit new_task_path
        fill_in 'Task Name', with: 'New Task'
        fill_in 'Task Description', with: 'Task Description'
        
        # Activate the Select2 dropdown
        # Simulate the user interaction with select2 dropdown
        find('.select2-selection--multiple').click
        # You may need to adjust the selector based on your specific implementation of select2
        find('.select2-results__options').find('.select2-results__option', text: student.full_name).click



      
        fill_in 'Experience Points', with: 50
        # Interact with the date picker if it's a special widget, otherwise just fill it in:
        fill_in 'Deadline', with: '2024-12-31'
      
        # If it's a checkbox for recording, you'd interact with it like this:
        check 'Allow Recording?'
      
        click_button 'Add Task'
        
        expect(page).to have_content('New Task', wait:5)
        expect(page).to have_content('Task Description')
        # More expectations for other fields
      end
  
    scenario 'Teacher deletes a task' do
      task = FactoryBot.create(:task, teacher: teacher, student: student)
      visit teachers_path
      accept_alert do
        click_link('Delete', href: task_path(task))
      end
      
      expect(page).not_to have_content(task.name)
      # Add any other expectations for confirmation of task deletion
    end
  end
  