<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->blog_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Blog</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Blog</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent blogbox">
        <div class="main--content">
            <div class="row">
                <div class="col-lg-8 order-lg-0 order-1">
                    <div class="card mb-3">
                        <a href="#"><img src="<?= base_url() ?>uploads/<?= $blog_view->blog_view_image ?>" class="card-img-top" alt="..."></a>
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <p><small><i class="fal fa-calendar-alt"></i> <?= $blog_view->posted_date ?></small></p>
                                <p><small><i class="fal fa-user"></i> admin</small></p>
                            </div>
                            <!-- Go to www.addthis.com/dashboard to customize your tools --> <div class="addthis_inline_share_toolbox mb-3 text-start"></div>
                            <h5 class="card-title"><a href="#"><?= $blog_view->blog_title ?></a></h5>
                            <?= $blog_view->blog_view_description ?>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 blogposts fixcontent order-lg-1 order-0">
                    <div class="theiaStickySidebar">
                        <div class="card">
                            <h5 class="card-header org-col">Recent Posts</h5>
                            <div class="card-body">
                                <ul>
                                    <?php foreach ($recent_blogs as $row) { ?>
                                        <li><a href="#"><?= $row->blog_title ?></a></li>
                                    <?php } ?>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


