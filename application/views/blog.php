<style>


    .pagination li a {
        position: relative;
        display: inline-block;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
        z-index: 1;
        border: 1px solid #e5e5e5;
        transition: all 500ms ease;
    }

    .pagination li.active  {
        background: #e25712;
        border-color: #e25712;
    }
    .pagination li.active  {
        color: #fff;
    }

    .pagination li {
        position: relative;
        display: inline-block;
        margin: 0px 3.5px;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
    }

    .pagination {
        position: relative;
        display: block;
        text-align:center;
    }
</style>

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
        <div class="row">
            <?php
            foreach ($blogs as $item) {
                ?>

                <div class="col-lg-4 col-md-6">
                    <div class="card mb-3">
                        <a href="<?= base_url() ?>blog_view/<?= $item->slug ?>"><img src="<?= base_url() ?>uploads/<?= $item->blog_image ?>" class="card-img-top" alt="..."></a>
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <p><small><i class="fal fa-calendar-alt"></i><?= $item->posted_date ?></small></p>
                                <p><small><i class="fal fa-user"></i> admin</small></p>
                            </div>
                            <h5 class="card-title"><a href="<?= base_url() ?>blog_view/<?= $item->slug ?>"><?= $item->blog_title ?></a></h5>
                            <p class="card-text"><?= $item->blog_description ?></p>
                        </div>
                    </div>
                </div>
            <?php } ?>
            <!--            <div class="col-lg-4 col-md-6">
                            <div class="card mb-3">
                                <a href="blog-view.php"><img src="images/blog-2.jpg" class="card-img-top" alt="..."></a>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <p><small><i class="fal fa-calendar-alt"></i> 21-12-2021</small></p>
                                        <p><small><i class="fal fa-user"></i> admin</small></p>
                                    </div>
                                    <h5 class="card-title"><a href="blog-view.php">Why Shouldn’t Ride Elephants in France</a></h5>
                                    <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-4 col-md-6">
                            <div class="card mb-3">
                                <a href="blog-view.php"><img src="images/blog-1.jpg" class="card-img-top" alt="..."></a>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <p><small><i class="fal fa-calendar-alt"></i> 21-12-2021</small></p>
                                        <p><small><i class="fal fa-user"></i> admin</small></p>
                                    </div>
                                    <h5 class="card-title"><a href="blog-view.php">Pack wisely before traveling</a></h5>
                                    <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6">
                            <div class="card mb-3">
                                <a href="blog-view.php"><img src="images/blog-2.jpg" class="card-img-top" alt="..."></a>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <p><small><i class="fal fa-calendar-alt"></i> 21-12-2021</small></p>
                                        <p><small><i class="fal fa-user"></i> admin</small></p>
                                    </div>
                                    <h5 class="card-title"><a href="blog-view.php">Why Shouldn’t Ride Elephants in France</a></h5>
                                    <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-4 col-md-6">
                            <div class="card mb-3">
                                <a href="blog-view.php"><img src="images/blog-1.jpg" class="card-img-top" alt="..."></a>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <p><small><i class="fal fa-calendar-alt"></i> 21-12-2021</small></p>
                                        <p><small><i class="fal fa-user"></i> admin</small></p>
                                    </div>
                                    <h5 class="card-title"><a href="blog-view.php">Pack wisely before traveling</a></h5>
                                    <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6">
                            <div class="card mb-3">
                                <a href="blog-view.php"><img src="images/blog-2.jpg" class="card-img-top" alt="..."></a>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <p><small><i class="fal fa-calendar-alt"></i> 21-12-2021</small></p>
                                        <p><small><i class="fal fa-user"></i> admin</small></p>
                                    </div>
                                    <h5 class="card-title"><a href="blog-view.php">Why Shouldn’t Ride Elephants in France</a></h5>
                                    <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                                </div>
                            </div>
                        </div>-->



        </div>
        <hr>
        <div class="row">
            <div class="col-lg-12">
                <nav aria-label="Page navigation example">
                    <ul class="pagination justify-content-center">

                        <?php echo $pagination['pagination'] ?>


                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>


