<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Welcome extends CI_Controller {

    public function index()
    {
        $this->output
            ->set_content_type('application/json')
            ->set_output(json_encode([
                'instance' => getenv('APP_NAME') ?: 'unknown',
                'status'   => 'ok'
            ]));
    }
}
