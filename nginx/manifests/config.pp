class nginx::config (
    String $index_source,
    String $index_owner,
    String $index_mode,
    String $vhost_owner,
    String $vhost_server_name,
    String $vhost_port,

){

    notice('Step1: creating directory /var/www/tutorial')
    file { '/var/www/tutorial':
      ensure => directory,
      owner => 'root',

    }
    
    notice('Step2: copying index.html file')
    file { '/var/www/tutorial/index.html':
      ensure => file,
      source => $index_source,
      owner => $index_owner,
      mode => $index_mode,
    }

    notice('Step3: copying template file in sites-enabled for this tutorial')
    file { '/etc/nginx/sites-enabled/tutorial':
        content => template('nginx/tutorial.erb'),
        owner => $vhost_owner,

    }


}