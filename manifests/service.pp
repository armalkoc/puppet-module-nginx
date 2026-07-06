class nginx::service(
    String $systemd_file,
    String $systemd_owner,
) {
    notice('Step4: copying systemd file')
    file { '/lib/systemd/system/nginx.service':
        ensure => file,
        source => $systemd_file,
        owner => $systemd_owner,
        notify => Service['nginx']
    }

    service { 'nginx':
        ensure => running,
        enable => true,
    }
}