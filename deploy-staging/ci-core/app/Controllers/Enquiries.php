<?php

namespace App\Controllers;

use CodeIgniter\RESTful\ResourceController;
use App\Models\EnquiryModel;

class Enquiries extends ResourceController
{
    protected $modelName = 'App\Models\EnquiryModel';
    protected $format    = 'json';

    public function index()
    {
        return $this->respond($this->model->findAll());
    }
    public function create()
    {
        $data = null;
        try {
            $data = $this->request->getJSON(true);
        } catch (\Throwable $e) {
            $raw = $this->request->getBody();
            if (!empty($raw)) {
                $data = json_decode($raw, true);
            }
        }
        if (empty($data)) {
            $data = $this->request->getPost() ?: [];
        }

        // Fallback eventEndDate if not provided
        if (empty($data['eventEndDate']) && !empty($data['eventStartDate'])) {
            $data['eventEndDate'] = $data['eventStartDate'];
        }

        // Sanitize budget for MySQL decimal field
        if (!isset($data['budget']) || $data['budget'] === '' || $data['budget'] === null) {
            $data['budget'] = null;
        } elseif (!is_numeric($data['budget'])) {
            $data['budget'] = 0.00;
        }

        // Handle JSON encoding for arrays
        if (isset($data['services'])) {
            if (is_array($data['services'])) {
                $data['services'] = json_encode($data['services']);
            }
        } else {
            $data['services'] = json_encode([]);
        }

        if (isset($data['events'])) {
            if (is_array($data['events'])) {
                $data['events'] = json_encode($data['events']);
            }
        } else {
            $data['events'] = json_encode([]);
        }

        if (empty($data['status'])) {
            $data['status'] = 'New';
        }
        
        if ($id = $this->model->insert($data)) {
            $created = $this->model->find($id);
            
            // --- SEND EMAIL ---
            $this->sendEnquiryEmail($created);
            
            return $this->respondCreated($created);
        }
        return $this->fail($this->model->errors());
    }

    public function show($id = null)
    {
        $data = $this->model->find($id);
        if ($data) {
            return $this->respond($data);
        }
        return $this->failNotFound('Not Found');
    }

    public function update($id = null)
    {
        $data = $this->request->getJSON(true);
        unset($data['_id'], $data['id']);
        
        if (isset($data['services']) && is_array($data['services'])) {
            $data['services'] = json_encode($data['services']);
        }
        if (isset($data['events']) && is_array($data['events'])) {
            $data['events'] = json_encode($data['events']);
        }
        
        if ($this->model->update($id, $data)) {
            return $this->respond($this->model->find($id));
        }
        return $this->fail($this->model->errors());
    }

    public function delete($id = null)
    {
        if ($this->model->delete($id)) {
            return $this->respondDeleted(['id' => $id]);
        }
        return $this->fail($this->model->errors());
    }

    private function sendEnquiryEmail($data)
    {
        try {
            $emailConfig = config('Email');
            if (empty($emailConfig->SMTPUser) || empty($emailConfig->SMTPPass)) {
                log_message('info', '[Enquiries::sendEnquiryEmail] SMTP credentials not set; skipping live email dispatch.');
                return;
            }

            $email = \Config\Services::email();
            $settingsModel = new \App\Models\SystemSettingsModel();
            $settings = $settingsModel->find(1);
            
            $fromEmail = !empty($settings['contactEmail']) ? $settings['contactEmail'] : 'noreply@thepatilphotography.com';
            $fromName = !empty($settings['businessName']) ? $settings['businessName'] : 'The Patil Photography';
            
            $email->setFrom($fromEmail, $fromName);
            $email->setTo('pixelproitsolutionsbusiness@gmail.com'); // Admin copy
            $email->setSubject('New Booking Enquiry: ' . ($data['groomName'] ?? '') . ' & ' . ($data['brideName'] ?? ''));
            
            $message = "You have received a new booking enquiry.\n\n";
            $message .= "Couples: " . ($data['groomName'] ?? '') . " & " . ($data['brideName'] ?? '') . "\n";
            $message .= "Phone: " . ($data['phoneNumber'] ?? '') . "\n";
            $message .= "Location: " . ($data['location'] ?? '') . "\n";
            $message .= "Event Date: " . ($data['eventStartDate'] ?? '') . "\n";
            $message .= "Message: " . ($data['message'] ?? '') . "\n";

            $email->setMessage($message);
            $email->send();
        } catch (\Throwable $e) {
            log_message('error', '[Enquiries::sendEnquiryEmail] ' . $e->getMessage());
        }
    }
}
