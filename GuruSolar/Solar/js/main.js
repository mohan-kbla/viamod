(function ($) {
    "use strict";

    // Navbar on scrolling
    $(window).scroll(function () {
        if ($(this).scrollTop() > 100) {
            $('.navbar').addClass('shadow-lg').css('background-color', 'rgba(33, 37, 41, 0.95)');
        } else {
            $('.navbar').removeClass('shadow-lg').css('background-color', 'rgba(33, 37, 41, 1)');
        }
    });


    // Smooth scrolling on the navbar links and buttons
    $(".navbar-nav a, .btn-scroll").on('click', function (event) {
        if (this.hash !== "") {
            event.preventDefault();
            
            $('html, body').animate({
                scrollTop: $(this.hash).offset().top - 45
            }, 1200, 'easeInOutExpo');
            
            if ($(this).parents('.navbar-nav').length) {
                $('.navbar-nav .active').removeClass('active');
                $(this).closest('a').addClass('active');
                $('.navbar-collapse').collapse('hide');
            }
        }
    });


    // Scroll to Bottom button
    $(window).scroll(function () {
        if ($(this).scrollTop() > 100) {
            $('.scroll-to-bottom').fadeOut('slow');
        } else {
            $('.scroll-to-bottom').fadeIn('slow');
        }
    });
    $('.scroll-to-bottom').click(function () {
        $('html, body').animate({
            scrollTop: $('#about').offset().top - 45
        }, 1200, 'easeInOutExpo');
    });
    
    
    // Back to top button
    $(window).scroll(function () {
        if ($(this).scrollTop() > 200) {
            $('.back-to-top').fadeIn('slow');
        } else {
            $('.back-to-top').fadeOut('slow');
        }
    });
    $('.back-to-top').click(function () {
        $('html, body').animate({scrollTop: 0}, 1200, 'easeInOutExpo');
        return false;
    });

    // Contact Form Handler
    $('#contactForm').on('submit', function (e) {
        e.preventDefault();
        var name = $('#name').val().trim();
        var email = $('#email').val().trim();
        var subject = $('#subject').val().trim();
        var message = $('#message').val().trim();

        if (name === '' || email === '' || message === '') {
            alert('Please fill in all required fields (Name, Email, and Message).');
            return;
        }

        var $alert = $('#contactAlert');
        $alert.removeClass('d-none alert-danger').addClass('alert-success').html('<i class="fa fa-check-circle mr-2"></i>Thank you, <strong>' + name + '</strong>! Your message has been sent successfully. We will get back to you shortly.').slideDown();
        $('#contactForm')[0].reset();

        setTimeout(function() {
            $alert.slideUp();
        }, 6000);
    });

    // Video Modal Handler
    $('.video-play-btn').on('click', function (e) {
        e.preventDefault();
        var videoId = $(this).data('video-id');
        if (videoId) {
            var embedUrl = 'https://www.youtube-nocookie.com/embed/' + videoId + '?autoplay=1&rel=0';
            $('#videoModalIframe').attr('src', embedUrl);
            $('#videoModal').modal('show');
        } else {
            var fallbackUrl = $(this).attr('href');
            window.open(fallbackUrl, '_blank');
        }
    });

    $('#videoModal').on('hidden.bs.modal', function () {
        $('#videoModalIframe').attr('src', '');
    });
    
})(jQuery);


